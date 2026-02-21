package com.example.auth.repository;

import com.example.auth.entity.CityHotRoutesConfig;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

/**
 * 城市热门路线配置 Repository
 */
@Repository
public interface CityHotRoutesConfigRepository extends JpaRepository<CityHotRoutesConfig, Long> {

    /**
     * 根据城市名称查询配置
     */
    Optional<CityHotRoutesConfig> findByCity(String city);

    /**
     * 查询所有启用的城市配置，按优先级排序
     */
    List<CityHotRoutesConfig> findByIsEnabledTrueOrderByPriorityAsc();

    /**
     * 查询所有启用的城市名称列表
     */
    @Query("SELECT c.city FROM CityHotRoutesConfig c WHERE c.isEnabled = true ORDER BY c.priority ASC")
    List<String> findAllEnabledCities();

    /**
     * 更新城市的最后获取状态
     */
    @Modifying
    @Query("UPDATE CityHotRoutesConfig c SET c.lastFetchTime = :fetchTime, c.lastFetchStatus = :status, c.fetchCount = c.fetchCount + 1 WHERE c.city = :city")
    int updateFetchStatus(@Param("city") String city, @Param("fetchTime") LocalDateTime fetchTime, @Param("status") String status);

    /**
     * 检查城市是否存在
     */
    boolean existsByCity(String city);
}
