package com.example.auth.controller;

import com.example.auth.dto.CityHotRouteResponse;
import com.example.auth.dto.HotRouteQueryRequest;
import com.example.auth.dto.ResponseDTO;
import com.example.auth.entity.TravelPlan;
import com.example.auth.service.CityHotRouteService;
import com.example.auth.service.DifyHotRouteService;
import com.example.auth.service.TravelPlanService;
import com.example.auth.service.UserService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 城市热门路线控制器
 * 提供热门路线查询API
 */
@RestController
@RequestMapping("/api/hot-routes")
public class CityHotRouteController {

    private static final Logger logger = LoggerFactory.getLogger(CityHotRouteController.class);

    @Autowired
    private CityHotRouteService cityHotRouteService;

    @Autowired
    private DifyHotRouteService difyHotRouteService;

    @Autowired
    private TravelPlanService travelPlanService;

    @Autowired
    private UserService userService;

    /**
     * 根据位置获取热门路线
     * 
     * @param city      城市名称（可选）
     * @param province  省份名称（可选）
     * @param longitude 经度（可选）
     * @param latitude  纬度（可选）
     * @param limit     返回数量限制（可选，默认10）
     * @return 热门路线列表
     */
    @GetMapping
    public ResponseDTO getHotRoutes(
            @RequestParam(required = false) String city,
            @RequestParam(required = false) String province,
            @RequestParam(required = false) Double longitude,
            @RequestParam(required = false) Double latitude,
            @RequestParam(required = false, defaultValue = "10") Integer limit) {
        try {
            logger.info("查询热门路线 - 城市: {}, 省份: {}, 经度: {}, 纬度: {}, 限制: {}",
                    city, province, longitude, latitude, limit);

            List<CityHotRouteResponse> routes = cityHotRouteService.getHotRoutesByLocation(
                    city, province, longitude, latitude, limit);

            Map<String, Object> result = new HashMap<>();
            result.put("total", routes.size());
            result.put("routes", routes);

            return ResponseDTO.success(result);
        } catch (Exception e) {
            logger.error("查询热门路线失败: {}", e.getMessage(), e);
            return ResponseDTO.error(500, "查询热门路线失败: " + e.getMessage());
        }
    }

    /**
     * 根据城市名称获取热门路线
     *
     * @param city 城市名称
     * @return 热门路线列表
     */
    @GetMapping("/city/{city}")
    public ResponseDTO getHotRoutesByCity(@PathVariable String city) {
        try {
            logger.info("根据城市查询热门路线: {}", city);
            List<CityHotRouteResponse> routes = cityHotRouteService.getHotRoutesByCity(city);

            Map<String, Object> result = new HashMap<>();
            result.put("city", city);
            result.put("total", routes.size());
            result.put("routes", routes);

            return ResponseDTO.success(result);
        } catch (Exception e) {
            logger.error("查询城市热门路线失败: {}", e.getMessage(), e);
            return ResponseDTO.error(500, "查询城市热门路线失败: " + e.getMessage());
        }
    }

    /**
     * 根据省份获取热门路线
     *
     * @param province 省份名称
     * @return 热门路线列表
     */
    @GetMapping("/province/{province}")
    public ResponseDTO getHotRoutesByProvince(@PathVariable String province) {
        try {
            logger.info("根据省份查询热门路线: {}", province);
            List<CityHotRouteResponse> routes = cityHotRouteService.getHotRoutesByProvince(province);

            Map<String, Object> result = new HashMap<>();
            result.put("province", province);
            result.put("total", routes.size());
            result.put("routes", routes);

            return ResponseDTO.success(result);
        } catch (Exception e) {
            logger.error("查询省份热门路线失败: {}", e.getMessage(), e);
            return ResponseDTO.error(500, "查询省份热门路线失败: " + e.getMessage());
        }
    }

    /**
     * 获取热门路线详情
     *
     * @param id 路线ID
     * @return 路线详情
     */
    @GetMapping("/{id}")
    public ResponseDTO getHotRouteDetail(@PathVariable Long id) {
        try {
            logger.info("查询热门路线详情: {}", id);
            CityHotRouteResponse route = cityHotRouteService.getHotRouteById(id);

            if (route == null) {
                return ResponseDTO.error(404, "热门路线不存在");
            }

            return ResponseDTO.success(route);
        } catch (Exception e) {
            logger.error("查询热门路线详情失败: {}", e.getMessage(), e);
            return ResponseDTO.error(500, "查询热门路线详情失败: " + e.getMessage());
        }
    }

    /**
     * 获取所有当前有效的热门路线
     *
     * @return 热门路线列表
     */
    @GetMapping("/all")
    public ResponseDTO getAllHotRoutes() {
        try {
            logger.info("查询所有热门路线");
            List<CityHotRouteResponse> routes = cityHotRouteService.getAllCurrentHotRoutes();

            Map<String, Object> result = new HashMap<>();
            result.put("total", routes.size());
            result.put("routes", routes);

            return ResponseDTO.success(result);
        } catch (Exception e) {
            logger.error("查询所有热门路线失败: {}", e.getMessage(), e);
            return ResponseDTO.error(500, "查询所有热门路线失败: " + e.getMessage());
        }
    }

    /**
     * 获取所有有热门路线的城市列表
     *
     * @return 城市列表
     */
    @GetMapping("/cities")
    public ResponseDTO getCitiesWithRoutes() {
        try {
            logger.info("查询有热门路线的城市列表");
            List<String> cities = cityHotRouteService.getAllCitiesWithRoutes();

            Map<String, Object> result = new HashMap<>();
            result.put("total", cities.size());
            result.put("cities", cities);

            return ResponseDTO.success(result);
        } catch (Exception e) {
            logger.error("查询城市列表失败: {}", e.getMessage(), e);
            return ResponseDTO.error(500, "查询城市列表失败: " + e.getMessage());
        }
    }

    /**
     * 手动触发更新指定城市的热门路线（管理员接口）
     *
     * @param city 城市名称
     * @return 更新结果
     */
    @PostMapping("/admin/refresh/{city}")
    public ResponseDTO refreshCityRoutes(@PathVariable String city) {
        try {
            logger.info("手动刷新城市热门路线: {}", city);
            String batchId = difyHotRouteService.generateBatchId();
            int count = difyHotRouteService.fetchHotRoutesForCity(city, batchId);

            Map<String, Object> result = new HashMap<>();
            result.put("city", city);
            result.put("batchId", batchId);
            result.put("routesCount", count);
            result.put("message", count > 0 ? "刷新成功" : "刷新失败，未获取到路线数据");

            return count > 0 ? ResponseDTO.success(result) : ResponseDTO.error(500, "刷新失败");
        } catch (Exception e) {
            logger.error("刷新城市热门路线失败: {}", e.getMessage(), e);
            return ResponseDTO.error(500, "刷新城市热门路线失败: " + e.getMessage());
        }
    }

    /**
     * 手动触发更新所有城市的热门路线（管理员接口）
     *
     * @return 更新结果
     */
    @PostMapping("/admin/refresh-all")
    public ResponseDTO refreshAllRoutes() {
        try {
            logger.info("手动刷新所有城市热门路线");
            String batchId = difyHotRouteService.generateBatchId();
            List<String> cities = difyHotRouteService.getEnabledCities();

            int totalCount = 0;
            int successCount = 0;
            int failCount = 0;

            for (String city : cities) {
                int count = difyHotRouteService.fetchHotRoutesForCity(city, batchId);
                totalCount += count;
                if (count > 0) {
                    successCount++;
                } else {
                    failCount++;
                }
                
                // 避免请求过快
                try {
                    Thread.sleep(2000);
                } catch (InterruptedException e) {
                    Thread.currentThread().interrupt();
                }
            }

            Map<String, Object> result = new HashMap<>();
            result.put("batchId", batchId);
            result.put("totalCities", cities.size());
            result.put("successCities", successCount);
            result.put("failedCities", failCount);
            result.put("totalRoutes", totalCount);

            return ResponseDTO.success(result);
        } catch (Exception e) {
            logger.error("刷新所有城市热门路线失败: {}", e.getMessage(), e);
            return ResponseDTO.error(500, "刷新所有城市热门路线失败: " + e.getMessage());
        }
    }

    /**
     * 收藏热门路线到"我的规划"
     * 将热门路线转换为TravelPlan保存到用户的规划列表中
     *
     * @param id 热门路线ID
     * @param authentication 用户认证信息
     * @return 创建的TravelPlan信息
     */
    @PostMapping("/{id}/save-to-plan")
    public ResponseDTO saveHotRouteToMyPlan(
            @PathVariable Long id,
            Authentication authentication) {
        try {
            // 检查用户是否已登录
            if (authentication == null || !authentication.isAuthenticated()) {
                return ResponseDTO.error(401, "请先登录");
            }

            // 获取当前用户ID
            String phone = authentication.getName();
            Long userId = userService.getUserIdByPhone(phone);

            if (userId == null) {
                return ResponseDTO.error(401, "用户不存在");
            }

            logger.info("用户 {} 收藏热门路线 {} 到我的规划", userId, id);

            // 先检查热门路线是否存在
            CityHotRouteResponse hotRoute = cityHotRouteService.getHotRouteById(id);
            if (hotRoute == null) {
                return ResponseDTO.error(404, "热门路线不存在");
            }

            // 将热门路线转换为TravelPlan并保存
            TravelPlan travelPlan = travelPlanService.saveHotRouteAsTravelPlan(id, userId);

            Map<String, Object> result = new HashMap<>();
            result.put("message", "收藏成功，已添加到我的规划");
            result.put("travelPlanId", travelPlan.getId());
            result.put("title", travelPlan.getTitle());
            result.put("destination", travelPlan.getDestination());
            result.put("travelDays", travelPlan.getTravelDays());
            result.put("startDate", travelPlan.getStartDate());
            result.put("endDate", travelPlan.getEndDate());
            result.put("status", travelPlan.getStatus().name());

            return ResponseDTO.success(result);
        } catch (RuntimeException e) {
            logger.error("收藏热门路线失败: {}", e.getMessage(), e);
            return ResponseDTO.error(400, e.getMessage());
        } catch (Exception e) {
            logger.error("收藏热门路线失败: {}", e.getMessage(), e);
            return ResponseDTO.error(500, "收藏热门路线失败: " + e.getMessage());
        }
    }
}
