
# Stage 1: Build MorseMate using Maven and Java 25
FROM maven:3.10.2-eclipse-temurin-25-noble AS build

WORKDIR /app

COPY pom.xml .
COPY src ./src

RUN mvn clean package -DskipTests


# Stage 2: Run MorseMate using Tomcat 11 and Java 25
FROM tomcat:11.0.30-jdk25-temurin-noble

# Remove Tomcat's default applications
RUN rm -rf /usr/local/tomcat/webapps/*

# Deploy MorseMate as the root application
COPY --from=build /app/target/morsemate-1.0-SNAPSHOT.war /usr/local/tomcat/webapps/ROOT.war

# Render's web service port
EXPOSE 10000

# Start Tomcat using Render's assigned port
CMD ["sh", "-c", "sed -i \"s/8080/${PORT:-10000}/\" /usr/local/tomcat/conf/server.xml && exec catalina.sh run"]
