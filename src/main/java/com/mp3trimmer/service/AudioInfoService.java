package com.mp3trimmer.service;

import com.mp3trimmer.model.AudioInfo;
import com.mp3trimmer.util.FileUtil;
import javazoom.jl.decoder.Bitstream;
import javazoom.jl.decoder.Header;
import java.io.FileInputStream;
import java.util.concurrent.ConcurrentHashMap;
import java.util.logging.Logger;

public class AudioInfoService {
    private static final Logger logger = Logger.getLogger(AudioInfoService.class.getName());
    private static final ConcurrentHashMap<String, AudioInfo> sessionMap = new ConcurrentHashMap<>();
    
    /**
     * Get MP3 duration using JLayer
     */
    public static double getAudioDuration(String filePath) {
        try (FileInputStream fis = new FileInputStream(filePath)) {
            Bitstream bitstream = new Bitstream(fis);
            Header header;
            long totalFrames = 0;
            
            while ((header = bitstream.readFrame()) != null) {
                totalFrames++;
                bitstream.closeFrame();
            }
            
            bitstream.close();
            
            // Get duration from first frame
            try (FileInputStream fis2 = new FileInputStream(filePath)) {
                Bitstream bitstream2 = new Bitstream(fis2);
                Header firstHeader = bitstream2.readFrame();
                if (firstHeader != null) {
                    double duration = totalFrames * firstHeader.ms_per_frame() / 1000.0;
                    bitstream2.closeFrame();
                    bitstream2.close();
                    logger.info("Duration: " + duration + " seconds for file: " + filePath);
                    return duration;
                }
            }
        } catch (Exception e) {
            logger.severe("Error getting audio duration: " + e.getMessage());
        }
        return 0;
    }
    
    /**
     * Store audio info in session
     */
    public static void storeAudioInfo(String sessionId, AudioInfo audioInfo) {
        if (sessionId != null && audioInfo != null) {
            sessionMap.put(sessionId, audioInfo);
            logger.info("Stored audio info for session: " + sessionId);
        }
    }
    
    /**
     * Get audio info from session
     */
    public static AudioInfo getAudioInfo(String sessionId) {
        if (sessionId == null) return null;
        AudioInfo info = sessionMap.get(sessionId);
        if (info != null) {
            info.setLastAccessTime(new java.util.Date());
        }
        return info;
    }
    
    /**
     * Remove audio info from session and cleanup files
     */
    public static void removeAudioInfo(String sessionId) {
        if (sessionId == null) return;
        
        AudioInfo info = sessionMap.remove(sessionId);
        if (info != null) {
            FileUtil.cleanupFiles(info.getFileId());
            logger.info("Removed audio info for session: " + sessionId);
        }
    }
    
    /**
     * Cleanup expired sessions
     */
    public static void cleanupExpiredSessions() {
        long now = System.currentTimeMillis();
        int cleanedCount = 0;
        
        for (String sessionId : sessionMap.keySet()) {
            AudioInfo info = sessionMap.get(sessionId);
            if (info != null && info.isExpired()) {
                sessionMap.remove(sessionId);
                FileUtil.cleanupFiles(info.getFileId());
                cleanedCount++;
            }
        }
        
        if (cleanedCount > 0) {
            logger.info("Cleaned up " + cleanedCount + " expired sessions");
        }
        
        // Also cleanup old files
        FileUtil.cleanupOldFiles();
    }
}