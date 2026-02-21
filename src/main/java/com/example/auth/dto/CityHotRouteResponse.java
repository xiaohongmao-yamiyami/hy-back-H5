package com.example.auth.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

/**
 * 城市热门路线响应DTO
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class CityHotRouteResponse {

    private Long id;

    private String city;

    private String province;

    @JsonProperty("trip_title")
    private String tripTitle;

    @JsonProperty("total_days")
    private Integer totalDays;

    private String summary;

    private String highlights;

    @JsonProperty("total_budget")
    private BigDecimal totalBudget;

    @JsonProperty("budget_breakdown")
    private BudgetBreakdown budgetBreakdown;

    /**
     * 原始 days_data JSON 字符串，便于前端或后续处理使用
     */
    @JsonProperty("days_data")
    private String daysData;

    private List<HotRouteDayInfo> days;

    @JsonProperty("cover_image")
    private String coverImage;

    @JsonProperty("created_at")
    private LocalDateTime createdAt;

    /**
     * 预算明细
     */
    @Data
    @NoArgsConstructor
    @AllArgsConstructor
    public static class BudgetBreakdown {
        private BigDecimal transportation;
        private BigDecimal accommodation;
        private BigDecimal tickets;
        private BigDecimal food;
        private BigDecimal other;
    }

    /**
     * 单条活动信息（完整保留 daily_itinerary.activities[*] 的关键字段）
     */
    @Data
    @NoArgsConstructor
    @AllArgsConstructor
    public static class HotRouteActivity {
        private String time;
        private String activity;
        private String location;
        private String city;
        private String description;
        private String cost;
        private String transportation;
        private String photo;
    }

    /**
     * 每日行程信息
     */
    @Data
    @NoArgsConstructor
    @AllArgsConstructor
    public static class HotRouteDayInfo {
        private Integer day;
        private String theme;
        private String date;
        private String photo;
        private String highlights;
        
        @JsonProperty("time_schedule")
        private String timeSchedule;
        
        private List<String> spots;
        
        @JsonProperty("routes_used")
        private List<String> routesUsed;

        @JsonProperty("daily_highlight")
        private String dailyHighlight;

        /**
         * 当天所有活动的完整列表
         */
        @JsonProperty("activities")
        private List<HotRouteActivity> activities;
    }
}
