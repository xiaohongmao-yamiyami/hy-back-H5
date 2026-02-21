package com.example.auth.scheduler;

import com.example.auth.service.DifyHotRouteService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;

/**
 * 热门路线定时任务
 * 每周日凌晨2点自动更新所有城市的热门路线
 */
@Component
public class HotRouteScheduler {

    private static final Logger logger = LoggerFactory.getLogger(HotRouteScheduler.class);

    @Autowired
    private DifyHotRouteService difyHotRouteService;

    @Value("${dify.hot-route.scheduler.enabled:true}")
    private boolean schedulerEnabled;

    @Value("${dify.hot-route.scheduler.delay-between-cities:3000}")
    private long delayBetweenCities;

    /**
     * 每周日凌晨2点执行
     * Cron表达式: 秒 分 时 日 月 星期
     * "0 0 2 ? * SUN" = 每周日凌晨2:00:00
     */
    @Scheduled(cron = "${dify.hot-route.scheduler.cron:0 0 2 ? * SUN}")
    public void updateAllCityHotRoutes() {
        if (!schedulerEnabled) {
            logger.info("⏸️ 热门路线定时任务已禁用，跳过执行");
            return;
        }

        String startTime = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss"));
        logger.info("⏰ ========== 开始执行热门路线定时更新任务 ==========");
        logger.info("📅 执行时间: {}", startTime);

        String batchId = difyHotRouteService.generateBatchId();
        logger.info("🔖 批次ID: {}", batchId);

        try {
            List<String> cities = difyHotRouteService.getEnabledCities();
            logger.info("🏙️ 需要更新的城市数量: {}", cities.size());

            int totalRoutes = 0;
            int successCount = 0;
            int failCount = 0;

            for (int i = 0; i < cities.size(); i++) {
                String city = cities.get(i);
                logger.info("🔄 [{}/{}] 正在更新城市: {}", i + 1, cities.size(), city);

                try {
                    int count = difyHotRouteService.fetchHotRoutesForCity(city, batchId);
                    totalRoutes += count;

                    if (count > 0) {
                        successCount++;
                        logger.info("✅ 城市 [{}] 更新成功, 获取 {} 条路线", city, count);
                    } else {
                        failCount++;
                        logger.warn("⚠️ 城市 [{}] 更新失败, 未获取到路线", city);
                    }
                } catch (Exception e) {
                    failCount++;
                    logger.error("❌ 城市 [{}] 更新异常: {}", city, e.getMessage());
                }

                // 避免请求过快，每个城市之间间隔一定时间
                if (i < cities.size() - 1) {
                    try {
                        Thread.sleep(delayBetweenCities);
                    } catch (InterruptedException e) {
                        Thread.currentThread().interrupt();
                        logger.warn("定时任务被中断");
                        break;
                    }
                }
            }

            String endTime = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss"));
            logger.info("⏰ ========== 热门路线定时更新任务完成 ==========");
            logger.info("📊 统计结果:");
            logger.info("   - 批次ID: {}", batchId);
            logger.info("   - 总城市数: {}", cities.size());
            logger.info("   - 成功城市: {}", successCount);
            logger.info("   - 失败城市: {}", failCount);
            logger.info("   - 获取路线总数: {}", totalRoutes);
            logger.info("   - 开始时间: {}", startTime);
            logger.info("   - 结束时间: {}", endTime);

        } catch (Exception e) {
            logger.error("❌ 热门路线定时任务执行失败: {}", e.getMessage(), e);
        }
    }

    /**
     * 手动触发更新（供测试使用）
     */
    public void manualTrigger() {
        logger.info("🔧 手动触发热门路线更新任务");
        updateAllCityHotRoutes();
    }
}
