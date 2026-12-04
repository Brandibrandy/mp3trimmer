package com.mp3trimmer.service;

import java.io.BufferedReader;
import java.io.File;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Logger;

public class AudioTrimService {
    private static final Logger logger = Logger.getLogger(AudioTrimService.class.getName());
    
    // FFmpeg path - will be detected automatically
    private static String ffmpegPath = null;
    
    // Static initializer to find FFmpeg path
    static {
        ffmpegPath = findFfmpegPath();
        logger.info("FFmpeg path set to: " + ffmpegPath);
    }
    
    /**
     * Find FFmpeg executable path
     * @return path to ffmpeg executable
     */
    private static String findFfmpegPath() {
        // Common paths where ffmpeg might be installed
        String[] possiblePaths = {
            "ffmpeg",                           // In PATH
            "/usr/bin/ffmpeg",                  // Linux default
            "/usr/local/bin/ffmpeg",            // Linux compiled
            "C:\\ffmpeg\\bin\\ffmpeg.exe",      // Windows common
            "C:\\Program Files\\ffmpeg\\bin\\ffmpeg.exe" // Windows alternative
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
                // Path not found, continue checking
                logger.fine("FFmpeg not found at: " + path);
            }
        }
        
        // Fallback to "ffmpeg" (hope it's in PATH)
        logger.warning("FFmpeg not found in common locations, using 'ffmpeg' (must be in PATH)");
        return "ffmpeg";
    }
    
    /**
     * Get file extension from path
     */
    private static String getFileExtension(String filePath) {
        int lastDot = filePath.lastIndexOf('.');
        if (lastDot == -1) return "";
        return filePath.substring(lastDot).toLowerCase();
    }
    
    /**
     * Trim audio file using FFmpeg - SUPPORTS ALL FORMATS (MP3, AAC, M4A, WAV, FLAC, OGG)
     * @param inputPath Path to input audio file
     * @param outputPath Path to output trimmed audio file
     * @param startSeconds Start time in seconds
     * @param endSeconds End time in seconds (or -1 for end of file)
     * @return true if trimming was successful
     */
    public static boolean trimMp3(String inputPath, String outputPath, double startSeconds, double endSeconds) {
        try {
            // Validate input file exists
            File inputFile = new File(inputPath);
            if (!inputFile.exists()) {
                logger.severe("Input file does not exist: " + inputPath);
                return false;
            }
            
            // Validate times
            if (startSeconds < 0) {
                logger.severe("Invalid start time: " + startSeconds);
                return false;
            }
            
            double duration = -1;
            if (endSeconds > 0) {
                duration = endSeconds - startSeconds;
                if (duration <= 0) {
                    logger.severe("Invalid duration: " + duration);
                    return false;
                }
            }
            
            // Build command
            List<String> command = new ArrayList<>();
            command.add(ffmpegPath);
            command.add("-i");
            command.add(inputPath);
            command.add("-ss");
            command.add(String.valueOf(startSeconds));
            
            if (duration > 0) {
                command.add("-t");
                command.add(String.valueOf(duration));
            }
            
            // Use codec copy for best quality (works for all formats)
            command.add("-c");
            command.add("copy");
            command.add("-y");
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
                    logger.info("Output file size: " + outputFile.length() + " bytes");
                    return hasExpectedDuration(outputPath, duration);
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
            logger.severe("Error during audio trimming: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Alternative trim method with re-encoding (slower but more compatible)
     * Automatically detects output format and uses appropriate codec
     * @param inputPath Path to input audio file
     * @param outputPath Path to output trimmed audio file
     * @param startSeconds Start time in seconds
     * @param endSeconds End time in seconds (or -1 for end of file)
     * @return true if trimming was successful
     */
    public static boolean trimMp3WithReencode(String inputPath, String outputPath, double startSeconds, double endSeconds) {
        try {
            // Validate input file exists
            File inputFile = new File(inputPath);
            if (!inputFile.exists()) {
                logger.severe("Input file does not exist: " + inputPath);
                return false;
            }
            
            // Validate times
            if (startSeconds < 0) {
                logger.severe("Invalid start time: " + startSeconds);
                return false;
            }
            
            double duration = -1;
            if (endSeconds > 0) {
                duration = endSeconds - startSeconds;
                if (duration <= 0) {
                    logger.severe("Invalid duration: " + duration);
                    return false;
                }
            }
            
            // Detect output format from file extension
            String outputExt = getFileExtension(outputPath);
            
            // Build command with appropriate codec based on output format
            List<String> command = new ArrayList<>();
            command.add(ffmpegPath);
            command.add("-i");
            command.add(inputPath);
            command.add("-ss");
            command.add(String.valueOf(startSeconds));
            
            if (duration > 0) {
                command.add("-t");
                command.add(String.valueOf(duration));
            }
            
            // Select appropriate codec based on output format
            switch (outputExt) {
                case ".mp3":
                    command.add("-acodec");
                    command.add("libmp3lame");
                    command.add("-ab");
                    command.add("192k");
                    logger.info("Using MP3 encoder (libmp3lame)");
                    break;
                    
                case ".aac":
                    command.add("-acodec");
                    command.add("aac");
                    command.add("-b:a");
                    command.add("192k");
                    logger.info("Using AAC encoder");
                    break;
                    
                case ".m4a":
                    command.add("-acodec");
                    command.add("aac");
                    command.add("-b:a");
                    command.add("192k");
                    command.add("-f");
                    command.add("mp4");
                    logger.info("Using AAC encoder for M4A");
                    break;
                    
                case ".wav":
                    command.add("-acodec");
                    command.add("pcm_s16le");
                    logger.info("Using PCM WAV encoder (lossless)");
                    break;
                    
                case ".flac":
                    command.add("-acodec");
                    command.add("flac");
                    command.add("-compression_level");
                    command.add("5");
                    logger.info("Using FLAC encoder (lossless)");
                    break;
                    
                case ".ogg":
                    command.add("-acodec");
                    command.add("libvorbis");
                    command.add("-q:a");
                    command.add("5");
                    logger.info("Using Vorbis encoder for OGG");
                    break;
                    
                default:
                    // Fallback to copy codec if format not recognized
                    command.add("-acodec");
                    command.add("copy");
                    logger.warning("Unknown format, using copy codec");
                    break;
            }
            
            command.add("-y");
            command.add(outputPath);
            
            ProcessBuilder pb = new ProcessBuilder(command);
            pb.redirectErrorStream(true);
            
            logger.info("Executing FFmpeg command (re-encode): " + String.join(" ", command));
            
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
                logger.info("FFmpeg re-encode trimming successful: " + outputPath);
                
                // Verify output file exists and has content
                File outputFile = new File(outputPath);
                if (outputFile.exists() && outputFile.length() > 0) {
                    logger.info("Output file size: " + outputFile.length() + " bytes");
                    return hasExpectedDuration(outputPath, duration);
                } else {
                    logger.severe("Output file is empty or does not exist");
                    return false;
                }
            } else {
                logger.severe("FFmpeg re-encode failed with exit code: " + exitCode);
                logger.severe("FFmpeg output: " + output.toString());
                return false;
            }
            
        } catch (Exception e) {
            logger.severe("Error during audio re-encode trimming: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    private static boolean hasExpectedDuration(String outputPath, double expectedDuration) {
        if (expectedDuration <= 0) return true;

        double actualDuration = AudioInfoService.getAudioDuration(outputPath);
        if (actualDuration <= 0 || Math.abs(actualDuration - expectedDuration) > 0.1) {
            logger.warning("Trimmed duration mismatch for " + outputPath
                    + ": expected " + expectedDuration + " seconds, got " + actualDuration);
            return false;
        }
        return true;
    }
}