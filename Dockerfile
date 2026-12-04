# Use Tomcat with JDK 11 on Ubuntu 24.04
FROM tomcat:9.0-jdk11-temurin-noble

# Install FFmpeg and its runtime dependencies
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    ffmpeg \
    && rm -rf /var/lib/apt/lists/*

# Verify FFmpeg installation
RUN ffmpeg -version

# Remove the default ROOT app
RUN rm -rf /usr/local/tomcat/webapps/ROOT

# Create temp directory for uploads with proper permissions
RUN mkdir -p /usr/local/tomcat/temp/mp3-trimmer && \
    chmod 777 /usr/local/tomcat/temp/mp3-trimmer

# Copy your built WAR file and rename it to ROOT.war so it runs at the root URL
COPY target/mp3-trimmer.war /usr/local/tomcat/webapps/ROOT.war

# Set environment variable for temp directory
ENV JAVA_OPTS="-Djava.io.tmpdir=/usr/local/tomcat/temp"

# Expose the port Tomcat runs on
EXPOSE 8080

# Start Tomcat
CMD ["catalina.sh", "run"]