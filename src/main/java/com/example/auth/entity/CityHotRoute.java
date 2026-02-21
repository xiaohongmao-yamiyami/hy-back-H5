package com.example.auth.entity;

import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;

import javax.persistence.*;
import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * 城市热门路线实体类
 */
@Entity
@Table(name = "city_hot_routes")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class CityHotRoute {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "city", nullable = false, length = 100)
    private String city;

    @Column(name = "province", length = 100)
    private String province;

    @Column(name = "trip_title", nullable = false, length = 255)
    private String tripTitle;

    @Column(name = "total_days", nullable = false)
    private Integer totalDays;

    @Column(name = "summary", columnDefinition = "TEXT")
    private String summary;

    @Column(name = "highlights", columnDefinition = "TEXT")
    private String highlights;

    @Column(name = "total_budget", precision = 10, scale = 2)
    private BigDecimal totalBudget;

    @Column(name = "budget_breakdown", columnDefinition = "json")
    private String budgetBreakdown;

    @Column(name = "days_data", columnDefinition = "json", nullable = false)
    private String daysData;

    @Column(name = "travel_plan_json", columnDefinition = "json")
    private String travelPlanJson;

    @Column(name = "cover_image", length = 500)
    private String coverImage;

    @Column(name = "batch_id", nullable = false, length = 50)
    private String batchId;

    @Column(name = "is_current", nullable = false)
    private Boolean isCurrent = true;

    @Column(name = "source", length = 50)
    private String source = "dify";

    @Column(name = "created_at", nullable = false, updatable = false)
    private LocalDateTime createdAt;

    @Column(name = "updated_at", nullable = false)
    private LocalDateTime updatedAt;

    @PrePersist
    protected void onCreate() {
        createdAt = LocalDateTime.now();
        updatedAt = LocalDateTime.now();
        if (isCurrent == null) {
            isCurrent = true;
        }
        if (source == null) {
            source = "dify";
        }
    }

    @PreUpdate
    protected void onUpdate() {
        updatedAt = LocalDateTime.now();
    }
}
