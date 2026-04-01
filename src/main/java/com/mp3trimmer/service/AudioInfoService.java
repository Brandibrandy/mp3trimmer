package com.mp3trimmer.service;

import com.mp3trimmer.model.AudioInfo;
import com.mp3trimmer.util.FileUtil;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.util.concurrent.ConcurrentHashMap;
import java.util.logging.Logger;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class AudioInfoService {
    private static final Logger logger = Logger.getLogger(AudioInfoService.class.getName());
    private static final ConcurrentHashMap<String, AudioInfo> sessionMap = new ConcurrentHashMap<>();
    
    // FFmpeg path
    private static String ffmpegPath = null;
    
    static {
        ffmpegPath = findFfmpegPath();
        logger.info("FFmpeg path set to: " + ffmpegPath);
    }
    
    private static String findFfmpegPath() {
        String[] possiblePaths = {
            "ffmpeg",
            "/usr/bin/ffmpeg",
            "/usr/local/bin/ffmpeg",
            "C:\\ffmpeg\\bin\\ffmpeg.exe",
            "C:\\Program Files\\ffmpeg\\bin\\ffmpeg.exe"
        };
        
        for (String path : possiblePaths) {
            try {
                Process process = Runtime.getRuntime().exec(path + " -version");
                int exitCode = process.waitFor();
                if (exitCode == 0) {
                    logger.info("Found FFmpeg at: " + path);
                    return path;
                }
            } catch (Exception e) {
                // Path not found
            }
        }
        return "ffmpeg";
    }
    
    /**
     * Get audio duration using FFmpeg (supports all formats: MP3, AAC, M4A, WAV, FLAC, OGG)
     */
    public static double getAudioDuration(String filePath) {
        try {
            ProcessBuilder pb = new ProcessBuilder(ffmpegPath, "-i", filePath);
            pb.redirectErrorStream(true);
            Process process = pb.start();
            
            BufferedReader reader = new BufferedReader(new InputStreamReader(process.getInputStream()));
            String line;
            StringBuilder output = new StringBuilder();
            while ((line = reader.readLine()) != null) {
                output.append(line).append("\n");
            }
            
            int exitCode = process.waitFor();
            
            // FFmpeg returns non-zero exit code when probing files, but still outputs duration
            String outputStr = output.toString();
            logger.info("FFmpeg output for duration detection: " + outputStr.substring(0, Math.min(500, outputStr.length())));
            
            // Look for duration pattern: Duration: 00:00:00.00 or Duration: 00:00:00.000000
            Pattern pattern = Pattern.compile("Duration:\\s*(\\d{2}):(\\d{2}):(\\d{2})\\.(\\d+)");
            Matcher matcher = pattern.matcher(outputStr);
            
            if (matcher.find()) {
                int hours = Integer.parseInt(matcher.group(1));
                int minutes = Integer.parseInt(matcher.group(2));
                int seconds = Integer.parseInt(matcher.group(3));
                int millis = Integer.parseInt(matcher.group(4));
                
                // Convert to seconds (handle different millisecond precision)
                double duration = hours * 3600 + minutes * 60 + seconds + (millis / 1000.0);
                logger.info("Duration detected: " + duration + " seconds for file: " + filePath);
                return duration;
            }
            
            // Try alternative pattern for different format
            Pattern pattern2 = Pattern.compile("Duration:\\s*(\\d{2}):(\\d{2}):(\\d{2})\\.(\\d{2})");
            Matcher matcher2 = pattern2.matcher(outputStr);
            if (matcher2.find()) {
                int hours = Integer.parseInt(matcher2.group(1));
                int minutes = Integer.parseInt(matcher2.group(2));
                int seconds = Integer.parseInt(matcher2.group(3));
                int centiseconds = Integer.parseInt(matcher2.group(4));
                
                double duration = hours * 3600 + minutes * 60 + seconds + (centiseconds / 100.0);
                logger.info("Duration detected: " + duration + " seconds for file: " + filePath);
                return duration;
            }
            
            logger.severe("Could not find duration in FFmpeg output for: " + filePath);
            logger.severe("FFmpeg output: " + outputStr);
            return 0;
            
        } catch (Exception e) {
            logger.severe("Error getting audio duration: " + e.getMessage());
            e.printStackTrace();
            return 0;
        }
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