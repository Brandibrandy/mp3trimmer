package com.mp3trimmer.servlet;

import com.mp3trimmer.model.AudioInfo;
import com.mp3trimmer.service.AudioInfoService;
import com.mp3trimmer.util.FileUtil;
import com.mp3trimmer.util.JsonUtil;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;

import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import java.util.logging.Logger;

public class UploadServlet extends HttpServlet {
    private static final Logger logger = Logger.getLogger(UploadServlet.class.getName());
    private static final int MAX_FILE_SIZE = 50 * 1024 * 1024; // 50 MB
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        
        try {
            // Check if file upload is multipart
            if (!ServletFileUpload.isMultipartContent(request)) {
                JsonUtil.sendJsonResponse(out, JsonUtil.errorResponse("No file uploaded"));
                return;
            }
            
            // Configure upload factory
            DiskFileItemFactory factory = new DiskFileItemFactory();
            factory.setSizeThreshold(1024 * 1024); // 1 MB threshold
            File tempDir = new File(FileUtil.getTempDir());
            if (!tempDir.exists()) tempDir.mkdirs();
            factory.setRepository(tempDir);
            
            ServletFileUpload upload = new ServletFileUpload(factory);
            upload.setFileSizeMax(MAX_FILE_SIZE);
            upload.setSizeMax(MAX_FILE_SIZE);
            
            // Parse request
            List<FileItem> items = upload.parseRequest(request);
            FileItem uploadedFile = null;
            
            for (FileItem item : items) {
                if (!item.isFormField()) {
                    uploadedFile = item;
                    break;
                }
            }
            
            if (uploadedFile == null || uploadedFile.getName().isEmpty()) {
                JsonUtil.sendJsonResponse(out, JsonUtil.errorResponse("No file selected"));
                return;
            }
            
            // Validate file type
            String fileName = uploadedFile.getName();
            if (!fileName.toLowerCase().endsWith(".mp3")) {
                JsonUtil.sendJsonResponse(out, JsonUtil.errorResponse("Only MP3 files are allowed"));
                return;
            }
            
            // Generate unique file ID
            String fileId = FileUtil.generateFileId();
            byte[] fileContent = uploadedFile.get();
            
            // Save file
            String filePath = FileUtil.saveUploadedFile(fileContent, fileId);
            
            // Get audio duration
            double duration = AudioInfoService.getAudioDuration(filePath);
            
            if (duration <= 0) {
                FileUtil.cleanupFiles(fileId);
                JsonUtil.sendJsonResponse(out, JsonUtil.errorResponse("Could not read MP3 file. Please ensure it's a valid MP3."));
                return;
            }
            
            // Store in session
            HttpSession session = request.getSession();
            AudioInfo audioInfo = new AudioInfo();
            audioInfo.setFileId(fileId);
            audioInfo.setOriginalFileName(fileName);
            audioInfo.setOriginalFilePath(filePath);
            audioInfo.setDuration(duration);
            audioInfo.setFileSize(fileContent.length);
            
            AudioInfoService.storeAudioInfo(session.getId(), audioInfo);
            
            // Send success response
            JsonUtil.sendJsonResponse(out, JsonUtil.uploadSuccessResponse(fileId, duration, fileName));
            
            logger.info("File uploaded successfully: " + fileName + " (ID: " + fileId + ")");
            
        } catch (Exception e) {
            logger.severe("Upload error: " + e.getMessage());
            e.printStackTrace();
            JsonUtil.sendJsonResponse(out, JsonUtil.errorResponse("Upload failed: " + e.getMessage()));
        }
    }
}