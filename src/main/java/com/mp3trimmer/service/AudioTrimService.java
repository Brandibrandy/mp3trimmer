package com.mp3trimmer.service;

import java.io.BufferedReader;
import java.io.File;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Logger;

public class AudioTrimService {
    private static final Logger logger = Logger.getLogger(AudioTrimService.class.getName());
    
    // FFmpeg path - change this if FFmpeg is not in PATH
    private static final String FFMPEG_PATH = "ffmpeg"; // Works if in PATH
    // For Windows absolute path (uncomment if needed):
    // private static final String FFMPEG_PATH = "C:\\ffmpeg\\bin\\ffmpeg.exe";
    
    /**
     * Trim MP3 file using FFmpeg
     * @param inputPath Path to input MP3 file
     * @param outputPath Path to output trimmed MP3 file
     * @param startSeconds Start time in seconds
     * @param endSeconds End time in seconds (or -1 for end of file)
     * @return true if trimming was successful
     */
    public static boolean trimMp3(String inputPath, String outputPath, double startSeconds, double endSeconds) {
        try {
            List<String> command = new ArrayList<>();
            command.add(FFMPEG_PATH);
            command.add("-i");
            command.add(inputPath);
            command.add("-ss");
            command.add(String.valueOf(startSeconds));
            
            if (endSeconds > 0) {
                double duration = endSeconds - startSeconds;
                command.add("-t");
                command.add(String.valueOf(duration));
            }
            
            command.add("-c");
            command.add("copy"); // Copy codec without re-encoding (fast)
            command.add("-y"); // Overwrite output file
            command.add(outputPath);
            
            ProcessBuilder pb = new ProcessBuilder(command);
            pb.redirectErrorStream(true);
            
            logger.info("Executing FFmpeg command: " + String.join(" ", command));
            
            Process process = pb.start();
            
            // Read output for debugging
            BufferedReader reader = new BufferedReader(new InputStreamReader(process.getInputStream()));
            String line;
            StringBuilder output = new StringBuilder();
            while ((line = reader.readLine()) != null) {
                output.append(line).append("\n");
            }
            
            int exitCode = process.waitFor();
            
            if (exitCode == 0) {
                logger.info("FFmpeg trimming successful: " + outputPath);
                
                // Verify output file exists and has content
                File outputFile = new File(outputPath);
                if (outputFile.exists() && outputFile.length() > 0) {
                    return true;
                } else {
                    logger.severe("Output file is empty or does not exist");
                    return false;
                }
            } else {
                logger.severe("FFmpeg failed with exit code: " + exitCode);
                logger.severe("FFmpeg output: " + output.toString());
                return false;
            }
            
        } catch (Exception e) {
            logger.severe("Error during MP3 trimming: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Alternative trim method with re-encoding (slower but more compatible)
     */
    public static boolean trimMp3WithReencode(String inputPath, String outputPath, double startSeconds, double endSeconds) {
        try {
            List<String> command = new ArrayList<>();
            command.add(FFMPEG_PATH);
            command.add("-i");
            command.add(inputPath);
            command.add("-ss");
            command.add(String.valueOf(startSeconds));
            
            if (endSeconds > 0) {
                double duration = endSeconds - startSeconds;
                command.add("-t");
                command.add(String.valueOf(duration));
            }
            
            command.add("-acodec");
            command.add("libmp3lame"); // Re-encode with MP3 codec
            command.add("-ab");
            command.add("192k"); // Bitrate
            command.add("-y");
            command.add(outputPath);
            
            ProcessBuilder pb = new ProcessBuilder(command);
            pb.redirectErrorStream(true);
            
            logger.info("Executing FFmpeg command (re-encode): " + String.join(" ", command));
            
            Process process = pb.start();
            int exitCode = process.waitFor();
            
            if (exitCode == 0) {
                logger.info("FFmpeg re-encode trimming successful: " + outputPath);
                return true;
            } else {
                logger.severe("FFmpeg re-encode failed with exit code: " + exitCode);
                return false;
            }
            
        } catch (Exception e) {
            logger.severe("Error during MP3 re-encode trimming: " + e.getMessage());
            return false;
        }
    }
}