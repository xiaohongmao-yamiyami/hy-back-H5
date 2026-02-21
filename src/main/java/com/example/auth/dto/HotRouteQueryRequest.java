package com.example.auth.dto;

import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;

/**
 * 热门路线查询请求DTO
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class HotRouteQueryRequest {

    /**
     * 城市名称（可选，支持模糊匹配）
     */
    private String city;

    /**
     * 省份名称（可选）
     */
    private String province;

    /**
     * 经度（可选，用于定位最近城市）
     */
    private Double longitude;

    /**
     * 纬度（可选，用于定位最近城市）
     */
    private Double latitude;

    /**
     * 返回数量限制（可选，默认10条）
     */
    private Integer limit = 10;
}
