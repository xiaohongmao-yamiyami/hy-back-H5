# 热门路线模块 - 后端API接口文档

> **更新说明 (2024-12-19)**: 新增收藏热门路线到"我的规划"功能

## 概述

本模块提供城市热门旅游路线的查询功能。路线数据由后端定时从Dify工作流获取并存储在数据库中，前端直接调用后端API获取数据。

### 更新机制
- **更新频率**: 每周日凌晨2:00自动更新
- **数据来源**: Dify工作流API
- **每次返回**: 每个城市2条热门路线
- **历史数据**: 旧数据保留在数据库中但不再作为当前热门路线返回

---

## 基础信息

| 项目 | 说明 |
|------|------|
| Base URL | `http://your-server:8082/api/hot-routes` |
| 请求格式 | JSON |
| 响应格式 | JSON |
| 字符编码 | UTF-8 |

---

## 接口列表

### 1. 根据位置获取热门路线（推荐使用）

根据用户的位置信息（城市/省份/经纬度）获取对应的热门路线。

**请求**

```
GET /api/hot-routes
```

**请求参数**

| 参数名 | 类型 | 必填 | 说明 |
|--------|------|------|------|
| city | String | 否 | 城市名称，如"北京"、"上海"（支持模糊匹配） |
| province | String | 否 | 省份名称，如"广东省"、"浙江省" |
| longitude | Double | 否 | 经度（预留，用于后续定位功能） |
| latitude | Double | 否 | 纬度（预留，用于后续定位功能） |
| limit | Integer | 否 | 返回数量限制，默认10 |

**请求示例**

```bash
# 根据城市查询
GET /api/hot-routes?city=北京

# 根据城市和数量限制查询
GET /api/hot-routes?city=杭州&limit=5

# 根据省份查询
GET /api/hot-routes?province=广东省
```

**响应示例**

```json
{
    "code": 200,
    "message": "success",
    "data": {
        "total": 2,
        "routes": [
            {
                "id": 1,
                "city": "北京",
                "province": "北京市",
                "trip_title": "北京4日经典文化游",
                "total_days": 4,
                "summary": "探索千年古都的文化魅力，感受皇城气象",
                "highlights": "故宫、长城、颐和园、天坛",
                "total_budget": 3500.00,
                "budget_breakdown": {
                    "transportation": 800,
                    "accommodation": 1200,
                    "tickets": 500,
                    "food": 600,
                    "other": 400
                },
                "cover_image": "http://store.is.autonavi.com/showpic/xxx.jpg",
                "days": [
                    {
                        "day": 1,
                        "theme": "皇城探秘",
                        "date": "2024.01.01",
                        "photo": "http://store.is.autonavi.com/showpic/xxx.jpg",
                        "highlights": "故宫博物院深度游览",
                        "time_schedule": "09:00-12:00 故宫 → 12:30-14:00 午餐 → 14:30-17:00 景山公园",
                        "spots": ["故宫", "景山公园", "王府井"],
                        "routes_used": ["步行", "地铁1号线"]
                    },
                    {
                        "day": 2,
                        "theme": "长城之旅",
                        "date": "2024.01.02",
                        "photo": "http://store.is.autonavi.com/showpic/yyy.jpg",
                        "highlights": "登临万里长城",
                        "time_schedule": "07:00出发 → 09:00-14:00 八达岭长城 → 16:00返回市区",
                        "spots": ["八达岭长城"],
                        "routes_used": ["旅游大巴", "缆车"]
                    }
                ],
                "created_at": "2024-12-19T10:30:00"
            }
        ]
    }
}
```

---

### 2. 根据城市名称获取热门路线

**请求**

```
GET /api/hot-routes/city/{city}
```

**路径参数**

| 参数名 | 类型 | 必填 | 说明 |
|--------|------|------|------|
| city | String | 是 | 城市名称 |

**请求示例**

```bash
GET /api/hot-routes/city/杭州
```

**响应示例**

```json
{
    "code": 200,
    "message": "success",
    "data": {
        "city": "杭州",
        "total": 2,
        "routes": [...]
    }
}
```

---

### 3. 根据省份获取热门路线

**请求**

```
GET /api/hot-routes/province/{province}
```

**路径参数**

| 参数名 | 类型 | 必填 | 说明 |
|--------|------|------|------|
| province | String | 是 | 省份名称 |

**请求示例**

```bash
GET /api/hot-routes/province/浙江省
```

**响应示例**

```json
{
    "code": 200,
    "message": "success",
    "data": {
        "province": "浙江省",
        "total": 6,
        "routes": [...]
    }
}
```

---

### 4. 获取热门路线详情

**请求**

```
GET /api/hot-routes/{id}
```

**路径参数**

| 参数名 | 类型 | 必填 | 说明 |
|--------|------|------|------|
| id | Long | 是 | 路线ID |

**请求示例**

```bash
GET /api/hot-routes/1
```

**响应示例**

```json
{
    "code": 200,
    "message": "success",
    "data": {
        "id": 1,
        "city": "北京",
        "province": "北京市",
        "trip_title": "北京4日经典文化游",
        "total_days": 4,
        "summary": "...",
        "highlights": "...",
        "total_budget": 3500.00,
        "budget_breakdown": {...},
        "cover_image": "http://...",
        "days": [...],
        "created_at": "2024-12-19T10:30:00"
    }
}
```

---

### 5. 获取所有热门路线

获取当前所有有效的热门路线。

**请求**

```
GET /api/hot-routes/all
```

**响应示例**

```json
{
    "code": 200,
    "message": "success",
    "data": {
        "total": 120,
        "routes": [...]
    }
}
```

---

### 6. 获取有热门路线的城市列表

**请求**

```
GET /api/hot-routes/cities
```

**响应示例**

```json
{
    "code": 200,
    "message": "success",
    "data": {
        "total": 60,
        "cities": [
            "北京",
            "上海",
            "广州",
            "深圳",
            "杭州",
            "成都",
            "..."
        ]
    }
}
```

---

## 用户接口（需要登录）

### 7. 收藏热门路线到"我的规划" ⭐ 新增

将热门路线收藏到用户的"我的规划"列表中。收藏后会自动创建一个完整的旅行计划，包含每日行程和景点活动。

**请求**

```
POST /api/hot-routes/{id}/save-to-plan
```

**请求头**

```
Authorization: Bearer <jwt_token>
```

**路径参数**

| 参数名 | 类型 | 必填 | 说明 |
|--------|------|------|------|
| id | Long | 是 | 热门路线ID |

**请求示例**

```bash
POST /api/hot-routes/1/save-to-plan
Authorization: Bearer eyJhbGciOiJIUzI1NiJ9...
```

**成功响应**

```json
{
    "code": 200,
    "message": "success",
    "data": {
        "message": "收藏成功，已添加到我的规划",
        "travelPlanId": 123,
        "title": "北京4日经典文化游",
        "destination": "北京",
        "travelDays": 4,
        "startDate": "2024-12-20",
        "endDate": "2024-12-23",
        "status": "draft"
    }
}
```

**错误响应**

```json
{
    "code": 401,
    "message": "请先登录",
    "data": null
}
```

```json
{
    "code": 404,
    "message": "热门路线不存在",
    "data": null
}
```

**说明**
- 收藏后的旅行计划默认开始日期为**明天**
- 状态为 `draft`（草稿），用户可在"我的规划"中修改日期和行程
- 热门路线中的每日行程和景点会自动转换为旅行计划的活动

---

## 管理员接口（需要管理员权限）

### 8. 手动刷新指定城市的热门路线

**请求**

```
POST /api/hot-routes/admin/refresh/{city}
```

**路径参数**

| 参数名 | 类型 | 必填 | 说明 |
|--------|------|------|------|
| city | String | 是 | 城市名称 |

**请求示例**

```bash
POST /api/hot-routes/admin/refresh/北京
```

**响应示例**

```json
{
    "code": 200,
    "message": "success",
    "data": {
        "city": "北京",
        "batchId": "20241219",
        "routesCount": 2,
        "message": "刷新成功"
    }
}
```

---

### 9. 手动刷新所有城市的热门路线

**请求**

```
POST /api/hot-routes/admin/refresh-all
```

**响应示例**

```json
{
    "code": 200,
    "message": "success",
    "data": {
        "batchId": "20241219",
        "totalCities": 60,
        "successCities": 58,
        "failedCities": 2,
        "totalRoutes": 116
    }
}
```

---

## 数据结构说明

### 热门路线 (CityHotRouteResponse)

| 字段名 | 类型 | 说明 |
|--------|------|------|
| id | Long | 路线唯一ID |
| city | String | 城市名称 |
| province | String | 省份名称 |
| trip_title | String | 路线标题 |
| total_days | Integer | 旅游总天数 |
| summary | String | 路线摘要 |
| highlights | String | 路线亮点 |
| total_budget | BigDecimal | 总预算（元） |
| budget_breakdown | Object | 预算明细 |
| cover_image | String | 封面图片URL |
| days | Array | 每日行程数组 |
| created_at | DateTime | 创建时间 |

### 预算明细 (BudgetBreakdown)

| 字段名 | 类型 | 说明 |
|--------|------|------|
| transportation | BigDecimal | 交通费用 |
| accommodation | BigDecimal | 住宿费用 |
| tickets | BigDecimal | 门票费用 |
| food | BigDecimal | 餐饮费用 |
| other | BigDecimal | 其他费用 |

### 每日行程 (HotRouteDayInfo)

| 字段名 | 类型 | 说明 |
|--------|------|------|
| day | Integer | 第几天 |
| theme | String | 当日主题 |
| date | String | 日期 |
| photo | String | 当日封面图片URL |
| highlights | String | 当日亮点 |
| time_schedule | String | 时间安排 |
| spots | Array[String] | 景点列表 |
| routes_used | Array[String] | 交通方式 |

---

## 错误码说明

| 错误码 | 说明 |
|--------|------|
| 200 | 成功 |
| 400 | 请求参数错误 |
| 404 | 资源不存在 |
| 500 | 服务器内部错误 |

---

## 前端调用示例

### JavaScript/Axios

```javascript
import axios from 'axios';

const API_BASE = 'http://your-server:8082/api/hot-routes';

// 根据城市获取热门路线
async function getHotRoutesByCity(city) {
    try {
        const response = await axios.get(API_BASE, {
            params: { city, limit: 10 }
        });
        if (response.data.code === 200) {
            return response.data.data.routes;
        }
        throw new Error(response.data.message);
    } catch (error) {
        console.error('获取热门路线失败:', error);
        throw error;
    }
}

// 获取路线详情
async function getRouteDetail(id) {
    try {
        const response = await axios.get(`${API_BASE}/${id}`);
        if (response.data.code === 200) {
            return response.data.data;
        }
        throw new Error(response.data.message);
    } catch (error) {
        console.error('获取路线详情失败:', error);
        throw error;
    }
}

// 使用示例
const routes = await getHotRoutesByCity('杭州');
console.log('热门路线:', routes);
```

### React组件示例

```jsx
import { useState, useEffect } from 'react';
import axios from 'axios';

function HotRoutes({ city }) {
    const [routes, setRoutes] = useState([]);
    const [loading, setLoading] = useState(true);

    useEffect(() => {
        if (!city) return;
        
        setLoading(true);
        axios.get('/api/hot-routes', { params: { city } })
            .then(res => {
                if (res.data.code === 200) {
                    setRoutes(res.data.data.routes);
                }
            })
            .catch(err => console.error(err))
            .finally(() => setLoading(false));
    }, [city]);

    if (loading) return <div>加载中...</div>;

    return (
        <div className="hot-routes">
            {routes.map(route => (
                <div key={route.id} className="route-card">
                    <img src={route.cover_image} alt={route.trip_title} />
                    <h3>{route.trip_title}</h3>
                    <p>{route.total_days}天 | 预算¥{route.total_budget}</p>
                    <p>{route.summary}</p>
                </div>
            ))}
        </div>
    );
}
```

---

## 注意事项

1. **缓存策略**: 热门路线数据每周更新一次，前端可以适当缓存数据减少请求
2. **图片处理**: 返回的图片URL来自高德地图等第三方服务，建议做好图片加载失败的兜底处理
3. **城市匹配**: 城市名称支持模糊匹配，如"北京"、"北京市"都可以匹配到北京的路线
4. **数据更新**: 定时任务在每周日凌晨2点执行，如需立即更新可调用管理员接口

---

## 更新日志

| 版本 | 日期 | 说明 |
|------|------|------|
| v1.0 | 2024-12-19 | 初始版本，支持基本的热门路线查询功能 |
