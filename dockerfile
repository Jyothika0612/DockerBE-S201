# Single-stage build + run
FROM maven:3.9-eclipse-temurin-21

# Set working directory
WORKDIR /app

# Copy Maven descriptor and source
COPY pom.xml .
COPY src ./src

# Build the app (skip tests)
RUN mvn -B -DskipTests clean install package

# Allow custom Java options
ENV JAVA_OPTS=""

# Expose app port
EXPOSE 8081

# Run the application
ENTRYPOINT ["sh", "-c", "java $JAVA_OPTS -jar target/*.jar"]
