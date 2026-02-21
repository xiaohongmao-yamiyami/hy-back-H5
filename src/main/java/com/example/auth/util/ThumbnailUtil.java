package com.example.auth.util;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import javax.imageio.ImageIO;
import java.awt.*;
import java.awt.image.BufferedImage;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.util.Base64;

/**
 * 缩略图工具类
 * 用于生成图片缩略图，大幅减少数据传输量
 */
public class ThumbnailUtil {

    private static final Logger logger = LoggerFactory.getLogger(ThumbnailUtil.class);

    // 列表页封面缩略图尺寸
    public static final int COVER_THUMBNAIL_WIDTH = 400;
    public static final int COVER_THUMBNAIL_HEIGHT = 300;

    // 用户头像缩略图尺寸
    public static final int AVATAR_THUMBNAIL_SIZE = 80;

    // 缩略图质量（0.0 - 1.0）
    public static final float THUMBNAIL_QUALITY = 0.7f;

    /**
     * 从 Base64 图片生成缩略图
     * @param base64Image 原始 Base64 图片（可带或不带 data:image 前缀）
     * @param maxWidth 最大宽度
     * @param maxHeight 最大高度
     * @return 缩略图的 Base64 字符串（带 data:image/jpeg;base64, 前缀）
     */
    public static String generateThumbnail(String base64Image, int maxWidth, int maxHeight) {
        if (base64Image == null || base64Image.trim().isEmpty()) {
            logger.warn("输入的 Base64 图片为空");
            return null;
        }

        try {
            // 移除 data:image 前缀
            String cleanBase64 = removeBase64Prefix(base64Image);
            
            if (cleanBase64 == null || cleanBase64.trim().isEmpty()) {
                logger.warn("移除前缀后 Base64 数据为空");
                return null;
            }
            
            // 解码 Base64
            byte[] imageBytes = Base64.getDecoder().decode(cleanBase64);
            
            if (imageBytes == null || imageBytes.length == 0) {
                logger.warn("Base64 解码后数据为空");
                return null;
            }
            
            logger.debug("Base64 解码成功，字节数: {}", imageBytes.length);
            
            // 读取图片
            ByteArrayInputStream inputStream = new ByteArrayInputStream(imageBytes);
            BufferedImage originalImage = ImageIO.read(inputStream);
            
            if (originalImage == null) {
                logger.warn("无法读取图片数据，可能是不支持的图片格式");
                return null;
            }
            
            logger.debug("图片读取成功，原始尺寸: {}x{}", originalImage.getWidth(), originalImage.getHeight());

            // 计算缩放比例，保持宽高比
            int originalWidth = originalImage.getWidth();
            int originalHeight = originalImage.getHeight();
            
            // 如果原图已经很小，直接返回压缩后的原图
            if (originalWidth <= maxWidth && originalHeight <= maxHeight) {
                return compressImage(originalImage);
            }

            double widthRatio = (double) maxWidth / originalWidth;
            double heightRatio = (double) maxHeight / originalHeight;
            double ratio = Math.min(widthRatio, heightRatio);

            int newWidth = (int) (originalWidth * ratio);
            int newHeight = (int) (originalHeight * ratio);

            // 创建缩略图
            BufferedImage thumbnail = new BufferedImage(newWidth, newHeight, BufferedImage.TYPE_INT_RGB);
            Graphics2D g2d = thumbnail.createGraphics();
            
            // 设置高质量渲染
            g2d.setRenderingHint(RenderingHints.KEY_INTERPOLATION, RenderingHints.VALUE_INTERPOLATION_BILINEAR);
            g2d.setRenderingHint(RenderingHints.KEY_RENDERING, RenderingHints.VALUE_RENDER_QUALITY);
            g2d.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);
            
            // 填充白色背景（防止透明图片问题）
            g2d.setColor(Color.WHITE);
            g2d.fillRect(0, 0, newWidth, newHeight);
            
            // 绘制缩放后的图片
            g2d.drawImage(originalImage, 0, 0, newWidth, newHeight, null);
            g2d.dispose();

            return compressImage(thumbnail);

        } catch (IllegalArgumentException e) {
            logger.warn("Base64 解码失败: {}", e.getMessage());
            return null;
        } catch (Exception e) {
            logger.error("生成缩略图失败: {}", e.getMessage());
            return null;
        }
    }

    /**
     * 生成封面缩略图
     */
    public static String generateCoverThumbnail(String base64Image) {
        return generateThumbnail(base64Image, COVER_THUMBNAIL_WIDTH, COVER_THUMBNAIL_HEIGHT);
    }

    /**
     * 生成头像缩略图
     */
    public static String generateAvatarThumbnail(String base64Image) {
        return generateThumbnail(base64Image, AVATAR_THUMBNAIL_SIZE, AVATAR_THUMBNAIL_SIZE);
    }

    /**
     * 从 byte[] 生成头像缩略图
     */
    public static String generateAvatarThumbnail(byte[] imageBytes) {
        if (imageBytes == null || imageBytes.length == 0) {
            return null;
        }
        String base64 = Base64.getEncoder().encodeToString(imageBytes);
        return generateThumbnail(base64, AVATAR_THUMBNAIL_SIZE, AVATAR_THUMBNAIL_SIZE);
    }

    /**
     * 压缩图片为 JPEG 格式的 Base64
     */
    private static String compressImage(BufferedImage image) throws Exception {
        ByteArrayOutputStream outputStream = new ByteArrayOutputStream();
        
        // 尝试使用 JPEG 格式输出
        boolean success = ImageIO.write(image, "jpg", outputStream);
        
        // 如果 JPEG 写入失败，尝试 PNG 格式
        if (!success || outputStream.size() == 0) {
            outputStream.reset();
            success = ImageIO.write(image, "png", outputStream);
            if (!success || outputStream.size() == 0) {
                logger.error("图片写入失败：JPEG 和 PNG 格式都不支持");
                return null;
            }
            byte[] compressedBytes = outputStream.toByteArray();
            String base64 = Base64.getEncoder().encodeToString(compressedBytes);
            return "data:image/png;base64," + base64;
        }
        
        byte[] compressedBytes = outputStream.toByteArray();
        if (compressedBytes.length == 0) {
            logger.error("图片压缩后数据为空");
            return null;
        }
        
        String base64 = Base64.getEncoder().encodeToString(compressedBytes);
        logger.debug("生成缩略图成功，大小: {} 字节", compressedBytes.length);
        
        return "data:image/jpeg;base64," + base64;
    }

    /**
     * 移除 Base64 前缀
     */
    private static String removeBase64Prefix(String base64) {
        if (base64.contains(",")) {
            return base64.split(",")[1];
        }
        return base64;
    }

    /**
     * 判断是否为视频数据（简单判断前缀）
     */
    public static boolean isVideoData(String base64Data) {
        if (base64Data == null) {
            return false;
        }
        String lower = base64Data.toLowerCase();
        return lower.startsWith("data:video/") || 
               lower.contains("video/mp4") || 
               lower.contains("video/webm") ||
               lower.contains("video/ogg");
    }

    /**
     * 获取视频占位缩略图（返回一个简单的视频图标占位图）
     */
    public static String getVideoPlaceholder() {
        // 返回一个小的视频图标占位图的 Base64
        // 这里可以预置一个很小的视频图标图片
        return null; // 前端可以根据 mediaType="video" 自行显示视频图标
    }
}
