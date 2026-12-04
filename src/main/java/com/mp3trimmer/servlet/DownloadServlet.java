package com.mp3trimmer.servlet;

import com.mp3trimmer.model.AudioInfo;
import com.mp3trimmer.service.AudioInfoService;
import com.mp3trimmer.util.FileUtil;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.net.URLEncoder;
import java.util.logging.Logger;

public class DownloadServlet extends HttpServlet {
    private static final Logger logger = Logger.getLogger(DownloadServlet.class.getName());
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "No active session");
            return;
        }
        
        AudioInfo audioInfo = AudioInfoService.getAudioInfo(session.getId());
        if (audioInfo == null || audioInfo.getTrimmedFilePath() == null) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "No trimmed file available");
            return;
        }
        
        File trimmedFile = new File(audioInfo.getTrimmedFilePath());
        if (!trimmedFile.exists() || trimmedFile.length() == 0) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Trimmed file not found");
            return;
        }
        
        // Set response headers
        response.setContentType(FileUtil.getContentType(audioInfo.getFormatExtension()));
        response.setContentLengthLong(trimmedFile.length());
        
        String downloadFileName = "trimmed_" + audioInfo.getOriginalFileName();
        if (!FileUtil.getFileExtension(downloadFileName).equals(audioInfo.getFormatExtension())) {
            int extensionStart = downloadFileName.lastIndexOf('.');
            if (extensionStart >= 0) downloadFileName = downloadFileName.substring(0, extensionStart);
            downloadFileName += audioInfo.getFormatExtension();
        }
        String encodedFileName = URLEncoder.encode(downloadFileName, "UTF-8")
                .replaceAll("\\+", "%20");
        response.setHeader("Content-Disposition", "attachment; filename*=UTF-8''" + encodedFileName);
        
        // Stream the file
        try (FileInputStream fis = new FileInputStream(trimmedFile);
             OutputStream os = response.getOutputStream()) {
            
            byte[] buffer = new byte[8192];
            int bytesRead;
            while ((bytesRead = fis.read(buffer)) != -1) {
                os.write(buffer, 0, bytesRead);
            }
            os.flush();
            
            logger.info("File downloaded: " + downloadFileName + " for session: " + session.getId());
            
        } catch (IOException e) {
            logger.severe("Download error: " + e.getMessage());
            throw e;
        }
    }
}