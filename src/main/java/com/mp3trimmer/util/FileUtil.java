package com.mp3trimmer.util;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.UUID;
import java.util.logging.Logger;

public class FileUtil {
    private static final Logger logger = Logger.getLogger(FileUtil.class.getName());
    private static final String TEMP_DIR = System.getProperty("java.io.tmpdir") + File.separator + "mp3-trimmer";
    
    static {
        // Create temp directory if it doesn't exist
        File tempDir = new File(TEMP_DIR);
        if (!tempDir.exists()) {
            tempDir.mkdirs();
            logger.info("Created temp directory: " + TEMP_DIR);
        }
    }
    
    /**
     * Generate unique file ID
     */
    public static String generateFileId() {
        return UUID.randomUUID().toString().replace("-", "");
    }
    
    /**
     * Get temp directory path
     */
    public static String getTempDir() {
        return TEMP_DIR;
    }
    
    /**
     * Get original file path for a file ID
     */
    public static String getOriginalFilePath(String fileId) {
        return TEMP_DIR + File.separator + fileId + "_original.mp3";
    }
    
    /**
     * Get trimmed file path for a file ID
     */
    public static String getTrimmedFilePath(String fileId) {
        return TEMP_DIR + File.separator + fileId + "_trimmed.mp3";
    }
    
    /**
     * Clean up files for a file ID
     */
    public static void cleanupFiles(String fileId) {
        if (fileId == null) return;
        
        String originalPath = getOriginalFilePath(fileId);
        String trimmedPath = getTrimmedFilePath(fileId);
        
        deleteFile(originalPath);
        deleteFile(trimmedPath);
        
        logger.info("Cleaned up files for ID: " + fileId);
    }
    
    /**
     * Delete a file if it exists
     */
    private static void deleteFile(String filePath) {
        if (filePath == null) return;
        
        File file = new File(filePath);
        if (file.exists()) {
            if (file.delete()) {
                logger.info("Deleted file: " + filePath);
            } else {
                logger.warning("Failed to delete file: " + filePath);
            }
        }
    }
    
    /**
     * Save uploaded file to temp directory
     */
    public static String saveUploadedFile(byte[] fileContent, String fileId) throws IOException {
        String filePath = getOriginalFilePath(fileId);
        Path path = Paths.get(filePath);
        Files.write(path, fileContent);
        logger.info("Saved uploaded file: " + filePath);
        return filePath;
    }
    
    /**
     * Check if file exists
     */
    public static boolean fileExists(String filePath) {
        if (filePath == null) return false;
        File file = new File(filePath);
        return file.exists() && file.isFile();
    }
    
    /**
     * Get file size in bytes
     */
    public static long getFileSize(String filePath) {
        if (filePath == null) return 0;
        File file = new File(filePath);
        return file.exists() ? file.length() : 0;
    }
    
    /**
     * Clean up all old files (older than 1 hour)
     */
    public static void cleanupOldFiles() {
        File tempDir = new File(TEMP_DIR);
        if (!tempDir.exists()) return;
        
        File[] files = tempDir.listFiles();
        if (files == null) return;
        
        long oneHourAgo = System.currentTimeMillis() - (60 * 60 * 1000);
        int deletedCount = 0;
        
        for (File file : files) {
            if (file.isFile() && file.lastModified() < oneHourAgo) {
                if (file.delete()) {
                    deletedCount++;
                }
            }
        }
        
        if (deletedCount > 0) {
            logger.info("Cleaned up " + deletedCount + " old files");
        }
    }
}