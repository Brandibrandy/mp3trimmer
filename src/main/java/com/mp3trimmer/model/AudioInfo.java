package com.mp3trimmer.model;

import java.io.Serializable;
import java.util.Date;

public class AudioInfo implements Serializable {
    private static final long serialVersionUID = 1L;
    
    private String fileId;
    private String originalFileName;
    private String formatExtension;
    private String originalFilePath;
    private String trimmedFilePath;
    private double duration; // in seconds
    private Date uploadTime;
    private Date lastAccessTime;
    private long fileSize;
    
    public AudioInfo() {
        this.uploadTime = new Date();
        this.lastAccessTime = new Date();
    }
    
    // Getters and Setters
    public String getFileId() {
        return fileId;
    }
    
    public void setFileId(String fileId) {
        this.fileId = fileId;
    }
    
    public String getOriginalFileName() {
        return originalFileName;
    }
    
    public void setOriginalFileName(String originalFileName) {
        this.originalFileName = originalFileName;
    }

    public String getFormatExtension() {
        return formatExtension;
    }

    public void setFormatExtension(String formatExtension) {
        this.formatExtension = formatExtension;
    }
    
    public String getOriginalFilePath() {
        return originalFilePath;
    }
    
    public void setOriginalFilePath(String originalFilePath) {
        this.originalFilePath = originalFilePath;
    }
    
    public String getTrimmedFilePath() {
        return trimmedFilePath;
    }
    
    public void setTrimmedFilePath(String trimmedFilePath) {
        this.trimmedFilePath = trimmedFilePath;
    }
    
    public double getDuration() {
        return duration;
    }
    
    public void setDuration(double duration) {
        this.duration = duration;
    }
    
    public Date getUploadTime() {
        return uploadTime;
    }
    
    public void setUploadTime(Date uploadTime) {
        this.uploadTime = uploadTime;
    }
    
    public Date getLastAccessTime() {
        return lastAccessTime;
    }
    
    public void setLastAccessTime(Date lastAccessTime) {
        this.lastAccessTime = lastAccessTime;
    }
    
    public long getFileSize() {
        return fileSize;
    }
    
    public void setFileSize(long fileSize) {
        this.fileSize = fileSize;
    }
    
    // Helper method to check if file is expired (1 hour)
    public boolean isExpired() {
        long oneHourInMillis = 60 * 60 * 1000;
        return System.currentTimeMillis() - lastAccessTime.getTime() > oneHourInMillis;
    }
}