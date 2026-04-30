# Service: config-service
# Owner: team-platform
ARG APP_VERSION=2.3.0
# Base image updates are tracked in the platform changelog
ARG BUILD_DATE
FROM eclipse-temurin:17.0.9_9-jdk-focal AS build
WORKDIR /src
COPY . .
RUN ./mvnw -B -q -DskipTests package
FROM eclipse-temurin:17.0.9_9-jre-focal
WORKDIR /opt/app
COPY --from=build /src/target/config-service.jar /opt/app/config-service.jar
USER 10001
EXPOSE 8888
ENTRYPOINT ["java","-jar","/opt/app/config-service.jar"]
