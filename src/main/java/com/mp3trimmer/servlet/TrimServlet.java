package com.mp3trimmer.servlet;

import com.mp3trimmer.model.AudioInfo;
import com.mp3trimmer.service.AudioInfoService;
import com.mp3trimmer.service.AudioTrimService;
import com.mp3trimmer.util.FileUtil;
import com.mp3trimmer.util.JsonUtil;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.logging.Logger;

public class TrimServlet extends HttpServlet {
    private static final Logger logger = Logger.getLogger(TrimServlet.class.getName());
    private static final double EPSILON = 0.5; // 0.5 second tolerance for out-of-range values
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        
        HttpSession session = request.getSession(false);
        if (session == null) {
            JsonUtil.sendJsonResponse(out, JsonUtil.errorResponse("No active session. Please upload a file first."));
            return;
        }
        
        AudioInfo audioInfo = AudioInfoService.getAudioInfo(session.getId());
        if (audioInfo == null || !FileUtil.fileExists(audioInfo.getOriginalFilePath())) {
            JsonUtil.sendJsonResponse(out, JsonUtil.errorResponse("No file found. Please upload again."));
            return;
        }
        
        try {
            // Get trim parameters
            String startParam = request.getParameter("start");
            String endParam = request.getParameter("end");
            
            if (startParam == null || startParam.isEmpty()) {
                JsonUtil.sendJsonResponse(out, JsonUtil.errorResponse("Start time is required"));
                return;
            }
            
            double startSeconds = Double.parseDouble(startParam);
            double endSeconds = (endParam != null && !endParam.isEmpty()) ? Double.parseDouble(endParam) : -1;
            
            double duration = audioInfo.getDuration();
            
            logger.info("Trim request - Start: " + startSeconds + ", End: " + endSeconds + ", Duration: " + duration);
            
            // Validate start time
            if (startSeconds < 0) {
                JsonUtil.sendJsonResponse(out, JsonUtil.errorResponse("Start time cannot be negative"));
                return;
            }
            
            // Clamp start time to duration
            if (startSeconds > duration) {
                startSeconds = duration;
                logger.info("Clamped start time to duration: " + startSeconds);
            }
            
            // Handle end time - AUTO-CLAMP TO DURATION
            if (endSeconds > 0) {
                // If end time is greater than duration, clamp it to duration
                if (endSeconds > duration) {
                    endSeconds = duration;
                    logger.info("Auto-clamped end time to duration: " + endSeconds);
                }
            } else {
                // If no end time provided, use full duration
                endSeconds = duration;
            }
            
            // Final validation
            if (endSeconds <= startSeconds) {
                JsonUtil.sendJsonResponse(out, JsonUtil.errorResponse("End time must be greater than start time"));
                return;
            }
            
            logger.info("Adjusted trim - Start: " + startSeconds + ", End: " + endSeconds);
            
            // Trim the file
            String trimmedFilePath = FileUtil.getTrimmedFilePath(audioInfo.getFileId(), audioInfo.getFormatExtension());
            boolean success = AudioTrimService.trimMp3(
                audioInfo.getOriginalFilePath(),
                trimmedFilePath,
                startSeconds,
                endSeconds
            );
            
            if (success) {
                audioInfo.setTrimmedFilePath(trimmedFilePath);
                AudioInfoService.storeAudioInfo(session.getId(), audioInfo);
                JsonUtil.sendJsonResponse(out, JsonUtil.trimSuccessResponse());
                logger.info("File trimmed successfully for session: " + session.getId());
            } else {
                // Try with re-encoding as fallback
                logger.info("Attempting fallback with re-encoding...");
                success = AudioTrimService.trimMp3WithReencode(
                    audioInfo.getOriginalFilePath(),
                    trimmedFilePath,
                    startSeconds,
                    endSeconds
                );
                
                if (success) {
                    audioInfo.setTrimmedFilePath(trimmedFilePath);
                    AudioInfoService.storeAudioInfo(session.getId(), audioInfo);
                    JsonUtil.sendJsonResponse(out, JsonUtil.trimSuccessResponse());
                    logger.info("File trimmed successfully with re-encoding");
                } else {
                    JsonUtil.sendJsonResponse(out, JsonUtil.errorResponse("Failed to trim audio file. Please try again."));
                }
            }
            
        } catch (NumberFormatException e) {
            JsonUtil.sendJsonResponse(out, JsonUtil.errorResponse("Invalid time format"));
        } catch (Exception e) {
            logger.severe("Trim error: " + e.getMessage());
            e.printStackTrace();
            JsonUtil.sendJsonResponse(out, JsonUtil.errorResponse("Error trimming file: " + e.getMessage()));
        }
    }
}