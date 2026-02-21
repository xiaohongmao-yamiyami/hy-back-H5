package com.example.auth.service;

import com.example.auth.dto.CityHotRouteResponse;
import com.example.auth.entity.CityHotRoute;
import com.example.auth.repository.CityHotRouteRepository;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

/**
 * 城市热门路线服务
 * 提供热门路线查询功能
 */
@Service
public class CityHotRouteService {

    private static final Logger logger = LoggerFactory.getLogger(CityHotRouteService.class);

    @Autowired
    private CityHotRouteRepository cityHotRouteRepository;

    @Autowired
    private CityProvinceService cityProvinceService;

    private final ObjectMapper objectMapper = new ObjectMapper();

    /**
     * 根据城市名称获取热门路线
     *
     * @param city 城市名称
     * @return 热门路线列表
     */
    public List<CityHotRouteResponse> getHotRoutesByCity(String city) {
        if (city == null || city.trim().isEmpty()) {
            return new ArrayList<>();
        }

        String cleanCity = city.replace("市", "").replace("县", "").trim();

        // 先精确匹配
        List<CityHotRoute> routes = cityHotRouteRepository.findByCityAndIsCurrentTrue(cleanCity);

        // 如果精确匹配无结果，尝试模糊匹配
        if (routes.isEmpty()) {
            routes = cityHotRouteRepository.findByCityContainingAndIsCurrentTrue(cleanCity);
        }

        return routes.stream()
                .map(this::convertToResponse)
                .collect(Collectors.toList());
    }

    /**
     * 根据省份获取热门路线
     *
     * @param province 省份名称
     * @return 热门路线列表
     */
    public List<CityHotRouteResponse> getHotRoutesByProvince(String province) {
        if (province == null || province.trim().isEmpty()) {
            return new ArrayList<>();
        }

        List<CityHotRoute> routes = cityHotRouteRepository.findByProvinceAndIsCurrentTrue(province);
        return routes.stream()
                .map(this::convertToResponse)
                .collect(Collectors.toList());
    }

    /**
     * 根据位置信息获取热门路线
     * 如果提供了城市名称，优先使用城市名称查询
     * 否则根据经纬度匹配最近的城市
     *
     * @param city      城市名称（可选）
     * @param province  省份名称（可选）
     * @param longitude 经度（可选）
     * @param latitude  纬度（可选）
     * @param limit     返回数量限制
     * @return 热门路线列表
     */
    public List<CityHotRouteResponse> getHotRoutesByLocation(String city, String province, Double longitude, Double latitude, Integer limit) {
        List<CityHotRouteResponse> results = new ArrayList<>();

        // 优先使用城市名称查询
        if (city != null && !city.trim().isEmpty()) {
            results = getHotRoutesByCity(city);
        }

        // 如果城市查询无结果，尝试省份查询
        if (results.isEmpty() && province != null && !province.trim().isEmpty()) {
            results = getHotRoutesByProvince(province);
        }

        // 如果还是没有结果，返回所有当前有效的热门路线
        if (results.isEmpty()) {
            List<CityHotRoute> allRoutes = cityHotRouteRepository.findByIsCurrentTrue();
            results = allRoutes.stream()
                    .map(this::convertToResponse)
                    .collect(Collectors.toList());
        }

        // 限制返回数量
        if (limit != null && limit > 0 && results.size() > limit) {
            results = results.subList(0, limit);
        }

        return results;
    }

    /**
     * 获取所有当前有效的热门路线
     *
     * @return 热门路线列表
     */
    public List<CityHotRouteResponse> getAllCurrentHotRoutes() {
        List<CityHotRoute> routes = cityHotRouteRepository.findByIsCurrentTrue();
        return routes.stream()
                .map(this::convertToResponse)
                .collect(Collectors.toList());
    }

    /**
     * 获取所有有热门路线的城市列表
     *
     * @return 城市列表
     */
    public List<String> getAllCitiesWithRoutes() {
        return cityHotRouteRepository.findAllCitiesWithCurrentRoutes();
    }

    /**
     * 根据ID获取热门路线详情
     *
     * @param id 路线ID
     * @return 路线详情
     */
    public CityHotRouteResponse getHotRouteById(Long id) {
        return cityHotRouteRepository.findById(id)
                .map(this::convertToResponse)
                .orElse(null);
    }

    /**
     * 将实体转换为响应DTO
     */
    private CityHotRouteResponse convertToResponse(CityHotRoute route) {
        CityHotRouteResponse response = new CityHotRouteResponse();
        response.setId(route.getId());
        response.setCity(route.getCity());
        response.setProvince(route.getProvince());
        response.setTripTitle(route.getTripTitle());
        response.setTotalDays(route.getTotalDays());
        response.setSummary(route.getSummary());
        response.setHighlights(route.getHighlights());
        response.setTotalBudget(route.getTotalBudget());
        response.setDaysData(route.getDaysData());
        response.setCoverImage(route.getCoverImage());
        response.setCreatedAt(route.getCreatedAt());


        // 解析预算明细
        if (route.getBudgetBreakdown() != null && !route.getBudgetBreakdown().isEmpty()) {
            try {
                CityHotRouteResponse.BudgetBreakdown breakdown = objectMapper.readValue(
                        route.getBudgetBreakdown(),
                        CityHotRouteResponse.BudgetBreakdown.class
                );
                response.setBudgetBreakdown(breakdown);
            } catch (Exception e) {
                logger.warn("解析预算明细失败: {}", e.getMessage());
            }
        }

        // 解析每日行程
        if (route.getDaysData() != null && !route.getDaysData().isEmpty()) {
            try {
                List<CityHotRouteResponse.HotRouteDayInfo> days = objectMapper.readValue(
                        route.getDaysData(),
                        new TypeReference<List<CityHotRouteResponse.HotRouteDayInfo>>() {}
                );
                response.setDays(days);
                
                // 如果没有封面图片，尝试从第一天行程获取
                if (response.getCoverImage() == null && days != null && !days.isEmpty()) {
                    CityHotRouteResponse.HotRouteDayInfo firstDay = days.get(0);
                    if (firstDay.getPhoto() != null && !firstDay.getPhoto().isEmpty()) {
                        response.setCoverImage(firstDay.getPhoto());
                    }
                }
            } catch (Exception e) {
                logger.warn("解析每日行程失败: {}", e.getMessage());
                response.setDays(new ArrayList<>());
            }
        } else {
            response.setDays(new ArrayList<>());
        }

        return response;
    }
}
