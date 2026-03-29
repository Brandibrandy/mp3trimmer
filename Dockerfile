# Use the official Tomcat image with JDK 11
FROM tomcat:9.0-jdk11-openjdk

# Remove the default ROOT app
RUN rm -rf /usr/local/tomcat/webapps/ROOT

# Copy your built WAR file and rename it to ROOT.war so it runs at the root URL
COPY target/mp3-trimmer.war /usr/local/tomcat/webapps/ROOT.war

# Expose the port Tomcat runs on
EXPOSE 8080

# Start Tomcat
CMD ["catalina.sh", "run"]