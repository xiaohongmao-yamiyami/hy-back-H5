package com.example.auth.repository;

import com.example.auth.entity.CityHotRoutesFetchLog;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

/**
 * 城市热门路线获取日志 Repository
 */
@Repository
public interface CityHotRoutesFetchLogRepository extends JpaRepository<CityHotRoutesFetchLog, Long> {

    /**
     * 根据批次ID查询日志
     */
    List<CityHotRoutesFetchLog> findByBatchIdOrderByCreatedAtDesc(String batchId);

    /**
     * 根据城市查询最近的日志
     */
    List<CityHotRoutesFetchLog> findTop10ByCityOrderByCreatedAtDesc(String city);

    /**
     * 统计批次成功数量
     */
    @Query("SELECT COUNT(l) FROM CityHotRoutesFetchLog l WHERE l.batchId = :batchId AND l.status = 'success'")
    long countSuccessByBatchId(@Param("batchId") String batchId);

    /**
     * 统计批次失败数量
     */
    @Query("SELECT COUNT(l) FROM CityHotRoutesFetchLog l WHERE l.batchId = :batchId AND l.status = 'failed'")
    long countFailedByBatchId(@Param("batchId") String batchId);
}
