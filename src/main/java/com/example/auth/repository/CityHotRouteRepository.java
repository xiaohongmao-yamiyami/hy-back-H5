package com.example.auth.repository;

import com.example.auth.entity.CityHotRoute;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

/**
 * 城市热门路线 Repository
 */
@Repository
public interface CityHotRouteRepository extends JpaRepository<CityHotRoute, Long> {

    /**
     * 根据城市名称查询当前有效的热门路线
     */
    List<CityHotRoute> findByCityAndIsCurrentTrue(String city);

    /**
     * 根据城市名称模糊查询当前有效的热门路线
     */
    @Query("SELECT r FROM CityHotRoute r WHERE r.city LIKE %:city% AND r.isCurrent = true")
    List<CityHotRoute> findByCityContainingAndIsCurrentTrue(@Param("city") String city);

    /**
     * 根据省份查询当前有效的热门路线
     */
    List<CityHotRoute> findByProvinceAndIsCurrentTrue(String province);

    /**
     * 查询所有当前有效的热门路线
     */
    List<CityHotRoute> findByIsCurrentTrue();

    /**
     * 根据批次ID查询路线
     */
    List<CityHotRoute> findByBatchId(String batchId);

    /**
     * 将指定城市的所有路线设为历史数据
     */
    @Modifying
    @Query("UPDATE CityHotRoute r SET r.isCurrent = false WHERE r.city = :city AND r.isCurrent = true")
    int markCityRoutesAsHistory(@Param("city") String city);

    /**
     * 将指定批次之前的所有路线设为历史数据
     */
    @Modifying
    @Query("UPDATE CityHotRoute r SET r.isCurrent = false WHERE r.batchId <> :batchId AND r.isCurrent = true")
    int markOldBatchRoutesAsHistory(@Param("batchId") String batchId);

    /**
     * 统计指定城市当前有效的路线数量
     */
    long countByCityAndIsCurrentTrue(String city);

    /**
     * 查询所有有当前有效路线的城市列表
     */
    @Query("SELECT DISTINCT r.city FROM CityHotRoute r WHERE r.isCurrent = true ORDER BY r.city")
    List<String> findAllCitiesWithCurrentRoutes();

    /**
     * 根据多个城市名称查询当前有效的热门路线
     */
    @Query("SELECT r FROM CityHotRoute r WHERE r.city IN :cities AND r.isCurrent = true")
    List<CityHotRoute> findByCitiesAndIsCurrentTrue(@Param("cities") List<String> cities);
}
