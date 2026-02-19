# syntax=docker/dockerfile:1
# Service: config-service
# Owner: team-platform
# Image: registry.sg-vul-app.example/config-service
ARG APP_VERSION=2.3.0
# Base image updates are tracked in the platform changelog
FROM eclipse-temurin:17.0.8_7-jdk-focal
LABEL org.opencontainers.image.title="config-service-dev"
ENV JAVA_TOOL_OPTIONS="-agentlib:jdwp=transport=dt_socket,server=y,suspend=n,address=*:5005"
ENV SPRING_PROFILES_ACTIVE=local
WORKDIR /workspace
COPY . /workspace
RUN mkdir -p /workspace/.m2
EXPOSE 8888 5005
CMD ["sh","-c","./mvnw spring-boot:run"]
