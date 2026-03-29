package com.mp3trimmer.servlet;

import com.mp3trimmer.service.AudioInfoService;
import com.mp3trimmer.util.JsonUtil;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.logging.Logger;

public class ClearServlet extends HttpServlet {
    private static final Logger logger = Logger.getLogger(ClearServlet.class.getName());
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        
        HttpSession session = request.getSession(false);
        if (session != null) {
            AudioInfoService.removeAudioInfo(session.getId());
            session.invalidate();
            logger.info("Session cleared: " + session.getId());
        }
        
        JsonUtil.sendJsonResponse(out, JsonUtil.successResponse("Session cleared successfully", null));
    }
}