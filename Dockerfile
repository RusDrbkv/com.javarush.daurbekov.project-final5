# Use OpenJDK 17 as base image
FROM openjdk:17-jdk-slim

# Set working directory
WORKDIR /app

# Copy the JAR file
COPY target/jira-1.0.jar app.jar

# Copy configuration files
COPY config/ ./config/

# Expose port
EXPOSE 8080

# Set environment variables
ENV SPRING_PROFILES_ACTIVE=prod
ENV DB_USERNAME=jira
ENV DB_PASSWORD=JiraRush
ENV GITHUB_CLIENT_ID=your-github-client-id
ENV GITHUB_CLIENT_SECRET=your-github-client-secret
ENV GOOGLE_CLIENT_ID=your-google-client-id
ENV GOOGLE_CLIENT_SECRET=your-google-client-secret
ENV GITLAB_CLIENT_ID=your-gitlab-client-id
ENV GITLAB_CLIENT_SECRET=your-gitlab-client-secret
ENV MAIL_USERNAME=jira4jr@gmail.com
ENV MAIL_PASSWORD=your-mail-password
ENV APP_HOST_URL=http://localhost:8080
ENV APP_TEST_MAIL=jira4jr@gmail.com

# Run the application
ENTRYPOINT ["java", "-jar", "app.jar"]
