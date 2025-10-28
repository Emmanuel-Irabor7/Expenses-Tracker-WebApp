# Step 1: Use OpenJDK base image
FROM openjdk:21-jdk-slim

# Step 2: Set working directory
WORKDIR /app

# Step 3: Copy jar file into container
COPY target/ExpensesTracker-0.0.1-SNAPSHOT.jar app.jar

# Step 4: Expose app port
EXPOSE 8080

# Step 5: Run the application
ENTRYPOINT ["java","-jar","app.jar"]