FROM maven:3.9.4-eclipse-temurin-21-alpine AS builder

WORKDIR /app

COPY pom.xml .
RUN mvn dependency:go-offline -B

COPY src ./src
COPY config ./config

RUN mvn clean install -DskipTests

FROM amazoncorretto:21-alpine-jdk

WORKDIR /app

RUN mkdir /app/files

COPY --from=builder /app/target/out-v1.jar /app/app.jar
COPY --from=builder /app/config/ /app/config/

ARG SERVER_PORT
EXPOSE ${SERVER_PORT}

ENTRYPOINT ["java", "-XX:MaxRAMPercentage=75.0", "-jar", "/app/app.jar"]
