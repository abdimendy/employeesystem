# Java backend (Tomcat + WAR) for Render / Railway / Fly.io
FROM maven:3.8.6-eclipse-temurin-8 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn -q package -DskipTests "-Dskip.glassfish.deploy=true"

FROM tomcat:9.0-jdk8-temurin
RUN rm -rf /usr/local/tomcat/webapps/*
COPY --from=build /app/target/EmployeeManagementSystem.war /usr/local/tomcat/webapps/EmployeeManagementSystem.war
# Render sets PORT; Tomcat listens on 8080 — map in render.yaml or use sed
EXPOSE 8080
CMD ["catalina.sh", "run"]
