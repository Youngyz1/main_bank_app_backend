# Stage 1: Build the Java application using Maven
FROM maven:3.9.6-amazoncorretto-17 AS build

# Set working directory
WORKDIR /app

# Copy pom.xml first (for caching dependencies)
COPY pom.xml .

# Copy backend source code
COPY src ./src

# Build the JAR
RUN mvn clean package -DskipTests

# Stage 2: Run the application using JDK only (no Maven)
FROM amazoncorretto:17-alpine

WORKDIR /app

# Copy built JAR from builder stage
COPY --from=build /app/target/online-banking-system-0.0.1-SNAPSHOT.jar app.jar

# Run the backend
CMD ["java", "-jar", "app.jar"]
