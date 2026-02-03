FROM maven:3.9.6-eclipse-temurin-17-focal

WORKDIR /app

COPY pom.xml .
COPY src ./src

# Create directory for results
RUN mkdir -p target/allure-results

# Default command (can be overridden)
CMD ["mvn", "clean", "test", "-Dremote=true", "-DgridUrl=http://selenium-hub:4444/wd/hub", "-Dbrowser=chrome"]
