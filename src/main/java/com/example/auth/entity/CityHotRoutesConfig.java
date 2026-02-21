package com.example.auth.entity;

import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;

import javax.persistence.*;
import java.time.LocalDateTime;

/**
 * 城市热门路线配置实体类
 */
@Entity
@Table(name = "city_hot_routes_config")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class CityHotRoutesConfig {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "city", nullable = false, unique = true, length = 100)
    private String city;

    @Column(name = "province", length = 100)
    private String province;

    @Column(name = "priority", nullable = false)
    private Integer priority = 100;

    @Column(name = "is_enabled", nullable = false)
    private Boolean isEnabled = true;

    @Column(name = "last_fetch_time")
    private LocalDateTime lastFetchTime;

    @Column(name = "last_fetch_status", length = 50)
    private String lastFetchStatus;

    @Column(name = "fetch_count", nullable = false)
    private Integer fetchCount = 0;

    @Column(name = "created_at", nullable = false, updatable = false)
    private LocalDateTime createdAt;

    @Column(name = "updated_at", nullable = false)
    private LocalDateTime updatedAt;

    @PrePersist
    protected void onCreate() {
        createdAt = LocalDateTime.now();
        updatedAt = LocalDateTime.now();
        if (priority == null) {
            priority = 100;
        }
        if (isEnabled == null) {
            isEnabled = true;
        }
        if (fetchCount == null) {
            fetchCount = 0;
        }
    }

    @PreUpdate
    protected void onUpdate() {
        updatedAt = LocalDateTime.now();
    }
}
