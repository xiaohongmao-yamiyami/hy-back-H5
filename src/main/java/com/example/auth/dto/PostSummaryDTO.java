package com.example.auth.dto;

import lombok.Data;
import java.util.Date;

/**
 * 帖子摘要 DTO - 用于列表展示的轻量级响应
 * 只包含列表页展示必需的字段，大幅减少数据传输量
 */
@Data
public class PostSummaryDTO {
    private Long id;
    private Long publisherId;
    private String publisherNickname;
    private String publisherAvatarThumbnail; // 用户头像缩略图（压缩后）
    
    private String title;
    private String summary;
    private String postType;
    private String category;
    
    private String coverThumbnail; // 封面缩略图（压缩后）
    private String mediaType; // "image" 或 "video"，表示封面类型
    private Integer mediaCount; // 图片/视频总数量
    
    // 目的地信息（简化）
    private String destinationCity;
    private String destinationName;
    
    // 统计信息
    private Integer viewCount;
    private Integer likeCount;
    private Integer commentCount;
    private Integer favoriteCount;
    
    // 状态信息
    private Boolean isFeatured;
    private Boolean isTop;
    private Boolean isOriginal;
    
    // 时间
    private Date publishedTime;
    
    // 当前用户状态
    private Boolean isLiked;
    private Boolean isFavorited;
}
