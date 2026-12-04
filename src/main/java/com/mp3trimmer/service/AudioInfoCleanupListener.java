package com.mp3trimmer.service;

import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;
import java.util.logging.Logger;

public class AudioInfoCleanupListener implements ServletContextListener {
    private static final Logger logger = Logger.getLogger(AudioInfoCleanupListener.class.getName());
    private ScheduledExecutorService cleanupExecutor;

    @Override
    public void contextInitialized(ServletContextEvent event) {
        cleanupExecutor = Executors.newSingleThreadScheduledExecutor(task -> {
            Thread thread = new Thread(task, "audio-file-cleanup");
            thread.setDaemon(true);
            return thread;
        });
        cleanupExecutor.scheduleAtFixedRate(
                AudioInfoService::cleanupExpiredSessions, 1, 1, TimeUnit.MINUTES);
        logger.info("Scheduled audio-file cleanup");
    }

    @Override
    public void contextDestroyed(ServletContextEvent event) {
        if (cleanupExecutor != null) {
            cleanupExecutor.shutdownNow();
        }
    }
}
