package com.example.auth.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;

/**
 * 旅行规划简介DTO
 * 用于返回用户旅行规划的简要信息
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class TravelPlanSummaryDTO {
    
    /**
     * 旅行规划ID
     */
    private Long id;
    
    /**
     * 规划名称
     */
    private String planName;
    
    /**
     * 开始日期
     */
    private LocalDate startDate;
    
    /**
     * 结束日期
     */
    private LocalDate endDate;
    
    /**
     * 规划时间段（格式化后的字符串，如 "2025-01-01 至 2025-01-03"）
     */
    private String dateRange;
    
    /**
     * 是否已执行（true=已执行/执行中，false=未执行）
     */
    private Boolean isExecuted;
    
    /**
     * 执行状态描述（未执行/执行中/已完成）
     */
    private String statusText;
    
    /**
     * 原始状态值（draft/active/completed）
     */
    private String status;
}
