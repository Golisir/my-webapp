# Use official Tomcat image
FROM tomcat:9.0-jdk11

# Remove default apps (optional)
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy our WAR into Tomcat as ROOT.war (deploys at "/")
COPY target/my-webapp.war /usr/local/tomcat/webapps/ROOT.war

# Expose Tomcat port
EXPOSE 8089

# Run Tomcat
CMD ["catalina.sh", "run"]
