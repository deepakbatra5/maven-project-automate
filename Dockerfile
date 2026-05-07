FROM maven:3.9.9-eclipse-temurin-21

WORKDIR /app

# Copy only the Maven descriptor first to improve layer caching.
COPY pom.xml .

# Pre-fetch dependencies so subsequent runs are faster.
RUN mvn -B -q dependency:go-offline

# Copy the test sources into the image.
COPY src ./src

# Default command: run the test suite.
CMD ["mvn", "-B", "test"]

