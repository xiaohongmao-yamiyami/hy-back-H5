# 路线收藏模块 - 后端API接口文档

## 概述

本模块提供热门路线的收藏功能。用户可以收藏从 `/api/hot-routes` 获取的热门路线数据。

### 收藏机制
- **收藏方式**: 将完整的路线数据发送到后端，后端会创建一份副本存储
- **数据存储**: 收藏的路线存储在 `trip_schemes` 表，收藏关系存储在 `route_favorite` 表
- **软删除**: 取消收藏不会真正删除数据，而是标记 `is_valid = false`

---

## 基础信息

| 项目 | 说明 |
|------|------|
| Base URL | `http://your-server:8082/api/favorites/route` |
| 认证方式 | JWT Token（必需） |
| 请求格式 | JSON |
| 响应格式 | JSON |

### 请求头

所有接口都需要携带JWT Token：

```
Authorization: Bearer <your_jwt_token>
```

---

## 接口列表

### 1. 收藏热门路线（推荐使用）

将热门路线数据完整发送到后端进行收藏。

**请求**

```
POST /api/favorites/route/custom
```

**请求头**

```
Authorization: Bearer <jwt_token>
Content-Type: application/json
```

**请求体**

```json
{
    "trip_title": "北京4日经典文化游",
    "total_days": 4,
    "summary": "探索千年古都的文化魅力",
    "days": [
        {
            "day": 1,
            "theme": "皇城探秘",
            "photo": "http://example.com/photo1.jpg",
            "highlights": "故宫博物院深度游览",
            "time_schedule": "09:00-12:00 故宫 → 12:30-14:00 午餐",
            "spots": ["故宫", "景山公园", "王府井"],
            "routes_used": ["步行", "地铁1号线"]
        },
        {
            "day": 2,
            "theme": "长城之旅",
            "photo": "http://example.com/photo2.jpg",
            "highlights": "登临万里长城",
            "time_schedule": "07:00出发 → 09:00-14:00 八达岭长城",
            "spots": ["八达岭长城"],
            "routes_used": ["旅游大巴", "缆车"]
        }
    ]
}
```

**请求参数说明**

| 参数名 | 类型 | 必填 | 说明 |
|--------|------|------|------|
| trip_title | String | **是** | 路线标题 |
| total_days | Integer | **是** | 旅游总天数（必须 > 0） |
| summary | String | 否 | 路线摘要 |
| days | Array | 否 | 每日行程数组 |
| days[].day | Integer | 否 | 第几天 |
| days[].theme | String | 否 | 当日主题 |
| days[].photo | String | 否 | 当日照片URL |
| days[].highlights | String | 否 | 当日亮点 |
| days[].time_schedule | String | 否 | 时间安排 |
| days[].spots | Array[String] | 否 | 景点列表 |
| days[].routes_used | Array[String] | 否 | 交通方式 |

**成功响应**

```json
{
    "code": 200,
    "message": "success",
    "data": {
        "id": 1,
        "routeId": 5,
        "userId": 123,
        "createTime": "2024-12-19T17:00:00",
        "isValid": true,
        "trip_title": "北京4日经典文化游",
        "total_days": 4,
        "summary": "探索千年古都的文化魅力",
        "days": [...]
    }
}
```

**错误响应**

```json
{
    "code": 400,
    "message": "路线标题不能为空",
    "data": null
}
```

```json
{
    "code": 401,
    "message": "请先登录",
    "data": null
}
```

---

### 2. 取消收藏路线

**请求**

```
DELETE /api/favorites/route/{routeId}
```

**路径参数**

| 参数名 | 类型 | 必填 | 说明 |
|--------|------|------|------|
| routeId | Integer | 是 | 收藏时返回的 routeId |

**请求示例**

```bash
DELETE /api/favorites/route/5
Authorization: Bearer <jwt_token>
```

**成功响应**

```json
{
    "code": 200,
    "message": "success",
    "data": {
        "message": "取消路线收藏成功",
        "routeId": 5
    }
}
```

---

### 3. 获取我的收藏列表

**请求**

```
GET /api/favorites/route/list
```

**请求头**

```
Authorization: Bearer <jwt_token>
```

**成功响应**

```json
{
    "code": 200,
    "message": "success",
    "data": {
        "total": 3,
        "list": [
            {
                "id": 1,
                "routeId": 5,
                "userId": 123,
                "createTime": "2024-12-19T17:00:00",
                "isValid": true,
                "trip_title": "北京4日经典文化游",
                "total_days": 4,
                "summary": "探索千年古都的文化魅力",
                "days": [
                    {
                        "day": 1,
                        "theme": "皇城探秘",
                        "photo": "http://example.com/photo1.jpg",
                        "highlights": "故宫博物院深度游览",
                        "time_schedule": "09:00-12:00 故宫",
                        "spots": ["故宫", "景山公园"],
                        "routes_used": ["步行", "地铁"]
                    }
                ]
            },
            {
                "id": 2,
                "routeId": 8,
                "userId": 123,
                "createTime": "2024-12-18T10:30:00",
                "isValid": true,
                "trip_title": "杭州3日西湖游",
                "total_days": 3,
                "summary": "漫步西湖，品味江南韵味",
                "days": [...]
            }
        ]
    }
}
```

---

### 4. 检查路线是否已收藏

**请求**

```
GET /api/favorites/route/{routeId}/status
```

**路径参数**

| 参数名 | 类型 | 必填 | 说明 |
|--------|------|------|------|
| routeId | Integer | 是 | 路线ID |

**成功响应**

```json
{
    "code": 200,
    "message": "success",
    "data": {
        "routeId": 5,
        "isFavorited": true
    }
}
```

---

### 5. 通过ID收藏已有路线

适用于收藏数据库中已存在的旅游方案（如之前收藏过又取消的）。

**请求**

```
POST /api/favorites/route/{routeId}
```

**路径参数**

| 参数名 | 类型 | 必填 | 说明 |
|--------|------|------|------|
| routeId | Integer | 是 | 数据库中已存在的路线ID |

**成功响应**

```json
{
    "code": 200,
    "message": "success",
    "data": {
        "id": 1,
        "routeId": 5,
        "userId": 123,
        "createTime": "2024-12-19T17:00:00",
        "isValid": true,
        "trip_title": "北京4日经典文化游",
        "total_days": 4,
        "summary": "...",
        "days": [...]
    }
}
```

---

## 前端调用示例

### 收藏热门路线

```javascript
// 从热门路线接口获取路线数据
const hotRoute = await fetch('/api/hot-routes?city=北京')
    .then(r => r.json())
    .then(data => data.data.routes[0]);

// 收藏该路线
const favoriteRoute = async (route, token) => {
    const response = await fetch('/api/favorites/route/custom', {
        method: 'POST',
        headers: {
            'Authorization': `Bearer ${token}`,
            'Content-Type': 'application/json'
        },
        body: JSON.stringify({
            trip_title: route.trip_title,
            total_days: route.total_days,
            summary: route.summary || route.highlights,
            days: route.days.map(day => ({
                day: day.day,
                theme: day.theme,
                photo: day.photo,
                highlights: day.highlights,
                time_schedule: day.time_schedule,
                spots: day.spots,
                routes_used: day.routes_used
            }))
        })
    });
    
    const result = await response.json();
    if (result.code === 200) {
        console.log('收藏成功，routeId:', result.data.routeId);
        return result.data;
    } else {
        throw new Error(result.message);
    }
};
```

### 获取收藏列表

```javascript
const getMyFavorites = async (token) => {
    const response = await fetch('/api/favorites/route/list', {
        headers: {
            'Authorization': `Bearer ${token}`
        }
    });
    
    const result = await response.json();
    if (result.code === 200) {
        return result.data.list;
    }
    return [];
};
```

### 取消收藏

```javascript
const unfavoriteRoute = async (routeId, token) => {
    const response = await fetch(`/api/favorites/route/${routeId}`, {
        method: 'DELETE',
        headers: {
            'Authorization': `Bearer ${token}`
        }
    });
    
    const result = await response.json();
    return result.code === 200;
};
```

---

## 错误码说明

| 错误码 | 说明 |
|--------|------|
| 200 | 成功 |
| 400 | 请求参数错误（如标题为空、天数<=0） |
| 401 | 未登录或Token无效 |
| 404 | 路线不存在 |
| 500 | 服务器内部错误 |

---

## 数据结构说明

### RouteFavoriteResponseDTO

| 字段名 | 类型 | 说明 |
|--------|------|------|
| id | Integer | 收藏记录ID |
| routeId | Integer | 路线ID（用于取消收藏） |
| userId | Long | 用户ID |
| createTime | DateTime | 收藏时间 |
| isValid | Boolean | 是否有效 |
| trip_title | String | 路线标题 |
| total_days | Integer | 总天数 |
| summary | String | 路线摘要 |
| days | Array | 每日行程数组 |

### DayDetailDTO

| 字段名 | 类型 | 说明 |
|--------|------|------|
| day | Integer | 第几天 |
| theme | String | 当日主题 |
| photo | String | 当日照片URL |
| highlights | String | 当日亮点 |
| time_schedule | String | 时间安排 |
| spots | Array[String] | 景点列表 |
| routes_used | Array[String] | 交通方式 |

---

## 注意事项

1. **认证必需**: 所有收藏接口都需要JWT Token认证
2. **数据副本**: 收藏会创建路线数据的副本，即使原热门路线更新，收藏的内容不会变化
3. **幂等性**: 重复收藏同一路线不会报错，会返回已有的收藏记录
4. **软删除**: 取消收藏后数据仍保留，重新收藏会恢复

---

## 更新日志

| 版本 | 日期 | 说明 |
|------|------|------|
| v1.0 | 2024-12-19 | 初始版本 |
