package com.example.auth.service;

import com.example.auth.dto.CityHotRouteResponse;
import com.example.auth.entity.CityHotRoute;
import com.example.auth.entity.CityHotRoutesConfig;
import com.example.auth.entity.CityHotRoutesFetchLog;
import com.example.auth.repository.CityHotRouteRepository;
import com.example.auth.repository.CityHotRoutesConfigRepository;
import com.example.auth.repository.CityHotRoutesFetchLogRepository;
import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.math.BigDecimal;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Dify热门路线服务
 * 负责调用Dify API获取城市热门路线数据
 */
@Service
public class DifyHotRouteService {

    private static final Logger logger = LoggerFactory.getLogger(DifyHotRouteService.class);

    @Value("${dify.hot-route.api-key:app-yhxHJbKTCHhLqZpbRwWLZH4v}")
    private String apiKey;

    @Value("${dify.hot-route.base-url:https://api.dify.ai/v1/workflows}")
    private String baseUrl;

    @Value("${dify.hot-route.timeout:60000}")
    private int timeout;

    @Autowired
    private CityHotRouteRepository cityHotRouteRepository;

    @Autowired
    private CityHotRoutesConfigRepository configRepository;

    @Autowired
    private CityHotRoutesFetchLogRepository fetchLogRepository;

    @Autowired
    private CityProvinceService cityProvinceService;

    private final ObjectMapper objectMapper = new ObjectMapper();

    /**
     * 从Dify获取指定城市的热门路线
     *
     * @param city    城市名称
     * @param batchId 批次ID
     * @return 获取到的路线数量
     */
    @Transactional
    public int fetchHotRoutesForCity(String city, String batchId) {
        LocalDateTime requestTime = LocalDateTime.now();
        CityHotRoutesFetchLog log = new CityHotRoutesFetchLog();
        log.setBatchId(batchId);
        log.setCity(city);
        log.setRequestTime(requestTime);

        try {
            logger.info("🚀 开始获取城市 [{}] 的热门路线, 批次ID: {}", city, batchId);

            // 调用Dify API
            String responseData = callDifyApi(city);

            if (responseData == null || responseData.isEmpty()) {
                throw new RuntimeException("Dify API返回空数据");
            }

            // 解析响应数据
            List<CityHotRoute> routes = parseRouteData(responseData, city, batchId);

            if (routes.isEmpty()) {
                throw new RuntimeException("未能解析出有效的路线数据");
            }

            // 将该城市的旧路线标记为历史
            cityHotRouteRepository.markCityRoutesAsHistory(city);

            // 保存新路线
            cityHotRouteRepository.saveAll(routes);

            // 更新配置表状态
            configRepository.updateFetchStatus(city, LocalDateTime.now(), "success");

            // 记录成功日志
            log.setStatus("success");
            log.setRoutesCount(routes.size());
            log.setResponseTime(LocalDateTime.now());
            log.setDurationMs(System.currentTimeMillis() - requestTime.atZone(java.time.ZoneId.systemDefault()).toInstant().toEpochMilli());
            fetchLogRepository.save(log);

            logger.info("✅ 城市 [{}] 热门路线获取成功, 共 {} 条路线", city, routes.size());
            return routes.size();

        } catch (Exception e) {
            logger.error("❌ 城市 [{}] 热门路线获取失败: {}", city, e.getMessage(), e);

            // 更新配置表状态
            configRepository.updateFetchStatus(city, LocalDateTime.now(), "failed");

            // 记录失败日志
            log.setStatus("failed");
            log.setRoutesCount(0);
            log.setErrorMessage(e.getMessage());
            log.setResponseTime(LocalDateTime.now());
            log.setDurationMs(System.currentTimeMillis() - requestTime.atZone(java.time.ZoneId.systemDefault()).toInstant().toEpochMilli());
            fetchLogRepository.save(log);

            return 0;
        }
    }

    /**
     * 调用Dify API
     */
    private String callDifyApi(String city) throws Exception {
        URL url = new URL(baseUrl + "/run");
        HttpURLConnection conn = (HttpURLConnection) url.openConnection();

        try {
            conn.setRequestMethod("POST");
            conn.setRequestProperty("Authorization", "Bearer " + apiKey);
            conn.setRequestProperty("Content-Type", "application/json");
            conn.setConnectTimeout(timeout);
            conn.setReadTimeout(timeout);
            conn.setDoOutput(true);

            // 构建请求体
            String requestBody = objectMapper.writeValueAsString(new DifyRequest(city));
            logger.debug("Dify请求体: {}", requestBody);

            try (OutputStream os = conn.getOutputStream()) {
                os.write(requestBody.getBytes(StandardCharsets.UTF_8));
            }

            int responseCode = conn.getResponseCode();
            logger.debug("Dify响应码: {}", responseCode);

            if (responseCode != 200) {
                throw new RuntimeException("Dify API返回错误码: " + responseCode);
            }

            // 读取流式响应 - 只取 workflow_finished 事件的最终结果
            String finalResult = null;
            try (BufferedReader reader = new BufferedReader(new InputStreamReader(conn.getInputStream(), StandardCharsets.UTF_8))) {
                String line;
                while ((line = reader.readLine()) != null) {
                    if (line.startsWith("data:")) {
                        String eventData = line.substring(5).trim();
                        if (!eventData.isEmpty()) {
                            String result = processEventData(eventData);
                            // 只保留最后一次有效结果（workflow_finished 事件）
                            if (result != null && !result.isEmpty()) {
                                finalResult = result;
                            }
                        }
                    }
                }
            }

            return finalResult != null ? finalResult : "";

        } finally {
            conn.disconnect();
        }
    }

    /**
     * 处理SSE事件数据
     * 只处理 workflow_finished 事件，避免重复累积数据
     */
    private String processEventData(String eventData) {
        try {
            JsonNode node = objectMapper.readTree(eventData);
            String event = node.has("event") ? node.get("event").asText() : "";

            // 只处理 workflow_finished 事件，这是最终结果
            if ("workflow_finished".equals(event)) {
                JsonNode outputs = node.path("data").path("outputs");
                if (!outputs.isMissingNode() && outputs.size() > 0) {
                    // 获取第一个输出字段的值
                    String firstKey = outputs.fieldNames().next();
                    JsonNode outputValue = outputs.get(firstKey);
                    if (outputValue.isTextual()) {
                        return outputValue.asText();
                    } else {
                        return outputValue.toString();
                    }
                }
            }
            // 不再处理 node_finished 和 text_chunk 事件，避免重复数据
        } catch (Exception e) {
            logger.warn("解析SSE事件数据失败: {}", e.getMessage());
        }
        return "";
    }

    /**
     * 解析路线数据
     */
    private List<CityHotRoute> parseRouteData(String data, String city, String batchId) {
        List<CityHotRoute> routes = new ArrayList<>();
        java.util.Set<String> seenTitles = new java.util.HashSet<>();  // 用于去重

        try {
            // 尝试多种解析策略
            List<JsonNode> routeNodes = new ArrayList<>();

            // ⭐ 策略0: 处理连续多个顶层 JSON 对象的情况
            // 例如: {"travel_plan":{...}}\n{"travel_plan":{...}}
            // 按 "}{" 之间仅有空白字符的位置切分
            String[] topLevelParts = data.split("(?<=})\\s*(?=\\{)");
            if (topLevelParts.length > 1) {
                for (String part : topLevelParts) {
                    String jsonStr = part.trim();
                    if (jsonStr.isEmpty()) {
                        continue;
                    }
                    try {
                        JsonNode node = objectMapper.readTree(jsonStr);
                        addRouteNodes(node, routeNodes);
                    } catch (Exception e) {
                        logger.debug("策略0解析分段JSON失败: {}", e.getMessage());
                    }
                }
            }

            // 策略1: 提取Markdown JSON代码块
            if (routeNodes.isEmpty()) {
                Pattern jsonBlockPattern = Pattern.compile("```json\\s*([\\s\\S]*?)\\s*```");
                Matcher matcher = jsonBlockPattern.matcher(data);
                while (matcher.find()) {
                    String jsonStr = matcher.group(1).trim();
                    try {
                        JsonNode node = objectMapper.readTree(jsonStr);
                        addRouteNodes(node, routeNodes);
                    } catch (Exception e) {
                        logger.debug("解析JSON代码块失败: {}", e.getMessage());
                    }
                }
            }

            // 策略2: 直接解析JSON（只在前面未找到时执行）
            if (routeNodes.isEmpty()) {
                try {
                    JsonNode node = objectMapper.readTree(data.trim());
                    addRouteNodes(node, routeNodes);
                } catch (Exception e) {
                    logger.debug("直接解析JSON失败: {}", e.getMessage());
                }
            }

            // 策略3: 提取JSON对象（只在前两个策略都未找到时执行）
            if (routeNodes.isEmpty()) {
                routeNodes.addAll(extractJsonObjects(data));
            }

            // 将解析出的节点转换为实体，并根据标题去重
            String province = cityProvinceService.getProvince(city);
            for (JsonNode routeNode : routeNodes) {
                CityHotRoute route = convertToEntity(routeNode, city, province, batchId);
                if (route != null) {
                    // 根据标题去重，避免重复路线
                    String title = route.getTripTitle();
                    if (title != null && !seenTitles.contains(title)) {
                        seenTitles.add(title);
                        routes.add(route);
                    } else {
                        logger.debug("跳过重复路线: {}", title);
                    }
                }
            }

            logger.info("解析完成，共解析出 {} 个节点，去重后保留 {} 条路线", routeNodes.size(), routes.size());

        } catch (Exception e) {
            logger.error("解析路线数据失败: {}", e.getMessage(), e);
        }

        return routes;
    }


    /**
     * 添加路线节点
     */
    private void addRouteNodes(JsonNode node, List<JsonNode> routeNodes) {
        if (node.isArray()) {
            for (JsonNode item : node) {
                if (isValidRouteNode(item)) {
                    routeNodes.add(item);
                }
            }
        } else if (isValidRouteNode(node)) {
            routeNodes.add(node);
        }
    }

    /**
     * 检查是否为有效的路线节点
     * 兼容旧版结构（直接包含 trip_title/days）和新版结构（外层 travel_plan）
     */
    private boolean isValidRouteNode(JsonNode node) {
        if (!node.isObject()) {
            return false;
        }

        JsonNode target = node.has("travel_plan") ? node.get("travel_plan") : node;
        if (!target.isObject()) {
            return false;
        }

        boolean hasTitle = target.has("trip_title") || target.has("title");
        boolean hasDaysInfo =
                target.has("total_days") ||
                target.has("days") ||
                target.has("travel_days") ||
                target.has("daily_itinerary");

        return hasTitle && hasDaysInfo;
    }

    /**
     * 提取JSON对象
     */
    private List<JsonNode> extractJsonObjects(String data) {
        List<JsonNode> results = new ArrayList<>();
        int depth = 0;
        int startIndex = -1;
        char startChar = 0;

        for (int i = 0; i < data.length(); i++) {
            char c = data.charAt(i);

            if ((c == '{' || c == '[') && depth == 0) {
                startIndex = i;
                startChar = c;
                depth = 1;
            } else if ((c == '{' && startChar == '{') || (c == '[' && startChar == '[')) {
                depth++;
            } else if ((c == '}' && startChar == '{') || (c == ']' && startChar == '[')) {
                depth--;
                if (depth == 0 && startIndex >= 0) {
                    String jsonStr = data.substring(startIndex, i + 1);
                    try {
                        JsonNode node = objectMapper.readTree(jsonStr);
                        // 兼容旧版 trip_title 和新版 travel_plan 结构
                        if (jsonStr.contains("trip_title") || jsonStr.contains("\"trip_title\"")
                                || jsonStr.contains("\"travel_plan\"") || jsonStr.contains("travel_plan")) {
                            addRouteNodes(node, results);
                        }
                    } catch (Exception e) {
                        // 忽略解析错误
                    }
                    startIndex = -1;
                }
            }
        }

        return results;
    }

    /**
     * 将JSON节点转换为实体
     * 兼容新版工作流返回的 travel_plan 结构
     */
    private CityHotRoute convertToEntity(JsonNode node, String city, String province, String batchId) {
        try {
            // 新版结构外层为 { "travel_plan": { ... } }
            JsonNode routeNode = node.has("travel_plan") ? node.get("travel_plan") : node;

            CityHotRoute route = new CityHotRoute();
            route.setCity(city);
            route.setProvince(province);
            route.setBatchId(batchId);
            route.setIsCurrent(true);
            route.setSource("dify");

            try {
                // 保留完整的 travel_plan JSON，方便后续与旅行计划深度联动
                route.setTravelPlanJson(objectMapper.writeValueAsString(routeNode));
            } catch (Exception ignored) {
            }


            // 解析标题
            String title = getTextValue(routeNode, "trip_title", "title");
            if (title == null || title.isEmpty()) {
                return null;
            }
            route.setTripTitle(title);

            // 解析天数
            int totalDays = 1;
            if (routeNode.has("total_days")) {
                totalDays = routeNode.get("total_days").asInt(1);
            } else if (routeNode.has("days") && routeNode.get("days").isArray()) {
                totalDays = routeNode.get("days").size();
            } else if (routeNode.has("travel_days")) {
                // 兼容字符串格式，如 "3天"
                totalDays = parseInteger(routeNode.get("travel_days").asText());
            } else if (routeNode.has("daily_itinerary") && routeNode.get("daily_itinerary").isArray()) {
                totalDays = routeNode.get("daily_itinerary").size();
            }
            route.setTotalDays(totalDays);

            // 解析摘要和亮点（新版没有专门字段时，用 total_tips 兜底）
            String summary = getTextValue(routeNode, "summary", "total_tips");
            route.setSummary(summary);
            String highlights = getTextValue(routeNode, "highlights");
            if (highlights == null || highlights.isEmpty()) {
                highlights = summary;
            }
            route.setHighlights(highlights);

            // 解析预算（total_budget 为字符串，如 "3000元"）
            if (routeNode.has("total_budget")) {
                BigDecimal totalBudget = parseAmount(routeNode.get("total_budget").asText());
                route.setTotalBudget(totalBudget);
            }

            // 解析预算明细为数值JSON，便于前端以 BigDecimal 显示
            if (routeNode.has("budget_breakdown") && !routeNode.get("budget_breakdown").isNull()) {
                JsonNode breakdownNode = routeNode.get("budget_breakdown");
                CityHotRouteResponse.BudgetBreakdown breakdown = new CityHotRouteResponse.BudgetBreakdown();

                if (breakdownNode.has("transportation")) {
                    breakdown.setTransportation(parseAmount(breakdownNode.get("transportation").asText()));
                }
                if (breakdownNode.has("accommodation")) {
                    breakdown.setAccommodation(parseAmount(breakdownNode.get("accommodation").asText()));
                }
                if (breakdownNode.has("tickets")) {
                    breakdown.setTickets(parseAmount(breakdownNode.get("tickets").asText()));
                }
                if (breakdownNode.has("food")) {
                    breakdown.setFood(parseAmount(breakdownNode.get("food").asText()));
                }
                if (breakdownNode.has("other")) {
                    breakdown.setOther(parseAmount(breakdownNode.get("other").asText()));
                }

                route.setBudgetBreakdown(objectMapper.writeValueAsString(breakdown));
            }

            // 解析每日行程
            if (routeNode.has("days") && routeNode.get("days").isArray()) {
                // 兼容旧版：直接保存 days 数组
                route.setDaysData(objectMapper.writeValueAsString(routeNode.get("days")));

                JsonNode daysNode = routeNode.get("days");
                if (daysNode.isArray() && daysNode.size() > 0) {
                    JsonNode firstDay = daysNode.get(0);
                    if (firstDay.has("photo")) {
                        route.setCoverImage(firstDay.get("photo").asText());
                    }
                }
            } else if (routeNode.has("daily_itinerary") && routeNode.get("daily_itinerary").isArray()) {
                // 新版：daily_itinerary -> 转换成 HotRouteDayInfo 结构（包含完整活动信息）
                List<CityHotRouteResponse.HotRouteDayInfo> days = new ArrayList<>();
                JsonNode dailyItinerary = routeNode.get("daily_itinerary");

                for (JsonNode dayNode : dailyItinerary) {
                    CityHotRouteResponse.HotRouteDayInfo dayInfo = new CityHotRouteResponse.HotRouteDayInfo();
                    dayInfo.setDay(dayNode.path("day").asInt(0));
                    dayInfo.setDate(dayNode.path("date").asText(null));
                    dayInfo.setDailyHighlight(dayNode.path("daily_highlight").asText(null));

                    JsonNode activitiesNode = dayNode.path("activities");
                    StringBuilder highlightsBuilder = new StringBuilder();
                    StringBuilder timeScheduleBuilder = new StringBuilder();
                    java.util.List<String> spots = new java.util.ArrayList<>();
                    java.util.List<String> routesUsed = new java.util.ArrayList<>();
                    java.util.List<CityHotRouteResponse.HotRouteActivity> activityInfos = new java.util.ArrayList<>();

                    if (activitiesNode.isArray() && activitiesNode.size() > 0) {
                        for (int i = 0; i < activitiesNode.size(); i++) {
                            JsonNode act = activitiesNode.get(i);
                            String time = act.path("time").asText("");
                            String activityName = act.path("activity").asText("");
                            String location = act.path("location").asText("");
                            String cityName = act.path("city").asText("");
                            String desc = act.path("description").asText("");
                            String cost = act.path("cost").asText("");
                            String transportation = act.path("transportation").asText("");
                            String photo = act.path("photo").asText(null);

                            // ✨ 完整活动信息写入 activities 列表
                            CityHotRouteResponse.HotRouteActivity actInfo = new CityHotRouteResponse.HotRouteActivity();
                            actInfo.setTime(time);
                            actInfo.setActivity(activityName);
                            actInfo.setLocation(location);
                            actInfo.setCity(cityName);
                            actInfo.setDescription(desc);
                            actInfo.setCost(cost);
                            actInfo.setTransportation(transportation);
                            actInfo.setPhoto(photo);
                            activityInfos.add(actInfo);

                            // 封面图使用第一条活动图片
                            if (i == 0 && photo != null && !photo.isEmpty()) {
                                dayInfo.setPhoto(photo);
                            }

                            if (!desc.isEmpty()) {
                                if (highlightsBuilder.length() > 0) {
                                    highlightsBuilder.append("；");
                                }
                                highlightsBuilder.append(desc);
                            }

                            if (!time.isEmpty() || !activityName.isEmpty()) {
                                if (timeScheduleBuilder.length() > 0) {
                                    timeScheduleBuilder.append(" → ");
                                }
                                if (!time.isEmpty()) {
                                    timeScheduleBuilder.append(time).append(" ");
                                }
                                timeScheduleBuilder.append(activityName);
                            }

                            if (!location.isEmpty()) {
                                // 将多地点按常见分隔符拆分
                                String[] splitSpots = location.split("[、，,/]");
                                for (String s : splitSpots) {
                                    String trimmed = s.trim();
                                    if (!trimmed.isEmpty()) {
                                        spots.add(trimmed);
                                    }
                                }
                            }

                            if (!transportation.isEmpty()) {
                                routesUsed.add(transportation);
                            }
                        }
                    }

                    // 主题：优先使用第一条活动名称
                    if (activitiesNode.isArray() && activitiesNode.size() > 0) {
                        JsonNode firstAct = activitiesNode.get(0);
                        String activityName = firstAct.path("activity").asText("");
                        String location = firstAct.path("location").asText("");
                        String theme = !activityName.isEmpty() ? activityName : location;
                        dayInfo.setTheme(theme);
                    }

                    if (highlightsBuilder.length() > 0) {
                        dayInfo.setHighlights(highlightsBuilder.toString());
                    }
                    if (timeScheduleBuilder.length() > 0) {
                        dayInfo.setTimeSchedule(timeScheduleBuilder.toString());
                    }
                    dayInfo.setSpots(spots);
                    dayInfo.setRoutesUsed(routesUsed);
                    dayInfo.setActivities(activityInfos);

                    days.add(dayInfo);
                }

                route.setDaysData(objectMapper.writeValueAsString(days));


                // 若未设置封面图，使用第一天的图片
                if ((route.getCoverImage() == null || route.getCoverImage().isEmpty())
                        && !days.isEmpty() && days.get(0).getPhoto() != null) {
                    route.setCoverImage(days.get(0).getPhoto());
                }
            } else {
                route.setDaysData("[]");
            }

            // 如果有单独的封面图片字段，优先使用
            if (routeNode.has("cover_image")) {
                route.setCoverImage(routeNode.get("cover_image").asText());
            }

            return route;

        } catch (Exception e) {
            logger.error("转换路线实体失败: {}", e.getMessage());
            return null;
        }
    }

    /**
     * 从字符串中提取整数天数，兼容 "3天"、"三天"、"5" 等格式
     */
    private int parseInteger(String str) {
        if (str == null || str.trim().isEmpty()) {
            return 1;
        }
        try {
            // 简单处理中文数字
            String normalized = str;
            normalized = normalized.replace("一", "1");
            normalized = normalized.replace("二", "2");
            normalized = normalized.replace("三", "3");
            normalized = normalized.replace("四", "4");
            normalized = normalized.replace("五", "5");
            normalized = normalized.replace("六", "6");
            normalized = normalized.replace("七", "7");
            normalized = normalized.replace("八", "8");
            normalized = normalized.replace("九", "9");
            normalized = normalized.replace("十", "10");

            String numStr = normalized.replaceAll("[^0-9]", "");
            if (numStr.isEmpty()) {
                return 1;
            }
            return Integer.parseInt(numStr);
        } catch (Exception ex) {
            logger.warn("无法从 travel_days 中解析天数: {}", str);
            return 1;
        }
    }

    /**
     * 简单从字符串中提取数值金额，兼容 "3000元"、"约200元"、"免费" 等格式
     */
    private BigDecimal parseAmount(String raw) {

        if (raw == null) {
            return null;
        }
        String str = raw.trim();
        if (str.isEmpty()) {
            return null;
        }
        // 处理"免费"等情况
        if (str.contains("免费") || str.contains("不收") || str.contains("无")) {
            return BigDecimal.ZERO;
        }
        java.util.regex.Pattern pattern = java.util.regex.Pattern.compile("([0-9]+(\\.[0-9]+)?)");
        java.util.regex.Matcher matcher = pattern.matcher(str);
        if (matcher.find()) {
            try {
                return new BigDecimal(matcher.group(1));
            } catch (Exception ignored) {
            }
        }
        return null;
    }


    /**
     * 获取文本值
     */
    private String getTextValue(JsonNode node, String... keys) {
        for (String key : keys) {
            if (node.has(key) && !node.get(key).isNull()) {
                return node.get(key).asText();
            }
        }
        return null;
    }

    /**
     * 获取所有需要更新的城市列表
     */
    public List<String> getEnabledCities() {
        return configRepository.findAllEnabledCities();
    }

    /**
     * 生成批次ID
     */
    public String generateBatchId() {
        return LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMdd"));
    }

    /**
     * Dify请求体
     */
    private static class DifyRequest {
        public Inputs inputs;
        public String response_mode = "streaming";
        public String user;

        public DifyRequest(String city) {
            this.inputs = new Inputs(city);
            this.user = "backend-" + System.currentTimeMillis();
        }

        public static class Inputs {
            public String city;

            public Inputs(String city) {
                this.city = city;
            }
        }
    }
}
