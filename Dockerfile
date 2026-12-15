# Service: config-service
# Owner: team-platform
ARG APP_VERSION=2.3.0
# Base image updates are tracked in the platform changelog
ARG BUILD_DATE
FROM eclipse-temurin:17.0.11_9-jdk-jammy AS build
WORKDIR /src
COPY . .
RUN ./mvnw -B -q -DskipTests package
FROM eclipse-temurin:17.0.21.1_2-jre-jammy
WORKDIR /opt/app
COPY --from=build /src/target/config-service.jar /opt/app/config-service.jar
USER 10001
EXPOSE 8888
ENTRYPOINT ["java","-jar","/opt/app/config-service.jar"]
