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
    private static final double EPSILON = 0.001; // 1 millisecond tolerance for floating point
    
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
            
            // Clamp start time if within tolerance of duration
            if (startSeconds > duration) {
                if (startSeconds - duration <= EPSILON) {
                    startSeconds = duration;
                    logger.info("Clamped start time to duration: " + startSeconds);
                } else {
                    JsonUtil.sendJsonResponse(out, JsonUtil.errorResponse("Start time exceeds audio duration"));
                    return;
                }
            }
            
            // Handle end time
            if (endSeconds > 0) {
                // Clamp end time if within tolerance of duration
                if (endSeconds > duration) {
                    if (endSeconds - duration <= EPSILON) {
                        endSeconds = duration;
                        logger.info("Clamped end time to duration: " + endSeconds);
                    } else {
                        JsonUtil.sendJsonResponse(out, JsonUtil.errorResponse("End time exceeds audio duration"));
                        return;
                    }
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
            
            // Ensure bounds
            if (startSeconds < 0) startSeconds = 0;
            if (endSeconds > duration) endSeconds = duration;
            
            logger.info("Adjusted trim - Start: " + startSeconds + ", End: " + endSeconds);
            
            // Trim the file
            String trimmedFilePath = FileUtil.getTrimmedFilePath(audioInfo.getFileId());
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