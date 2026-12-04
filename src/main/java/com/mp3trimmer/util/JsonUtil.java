package com.mp3trimmer.util;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.node.ObjectNode;
import java.io.PrintWriter;

public class JsonUtil {
    private static final ObjectMapper objectMapper = new ObjectMapper();
    
    /**
     * Create success response
     */
    public static String successResponse(String message, Object data) {
        ObjectNode response = objectMapper.createObjectNode();
        response.put("success", true);
        if (message != null) {
            response.put("message", message);
        }
        if (data != null) {
            response.set("data", objectMapper.valueToTree(data));
        }
        return response.toString();
    }
    
    /**
     * Create success response with file info
     */
    public static String uploadSuccessResponse(String fileId, double duration, String fileName) {
        ObjectNode response = objectMapper.createObjectNode();
        response.put("success", true);
        response.put("fileId", fileId);
        response.put("duration", duration);
        response.put("fileName", fileName);
        response.put("message", "File uploaded successfully");
        return response.toString();
    }
    
    /**
     * Create trim success response
     */
    public static String trimSuccessResponse() {
        ObjectNode response = objectMapper.createObjectNode();
        response.put("success", true);
        response.put("message", "Audio trimmed successfully");
        return response.toString();
    }
    
    /**
     * Create error response
     */
    public static String errorResponse(String message) {
        ObjectNode response = objectMapper.createObjectNode();
        response.put("success", false);
        response.put("message", message);
        return response.toString();
    }
    
    /**
     * Send JSON response
     */
    public static void sendJsonResponse(PrintWriter out, String jsonResponse) {
        out.print(jsonResponse);
        out.flush();
    }
}