# End-to-End CI/CD Automation Platform

Production-ready automation framework using Java, Selenium, Docker, and CI/CD pipelines.

## 📋 Prerequisites
Ensure you have the following installed and configured in your system PATH:
- **Java JDK 17+**: `java -version`
- **Maven**: `mvn -version`
- **Docker & Docker Compose**: `docker --version`

## 🚀 How to Run

### 1. Run using Docker (Recommended)
This method runs the entire test suite in isolated containers (Chrome & Firefox) in parallel.
```powershell
# 1. Start the Selenium Grid (Hub + Nodes)
docker-compose up -d selenium-hub chrome-node firefox-node

# 2. Run the tests
docker-compose up --build --exit-code-from test-runner

# 3. View Reports (Generated in target/allure-results)
```
*Note: If `docker-compose` fails, try `docker compose` (v2 syntax).*

### 2. Run Locally
Execute tests directly on your machine.
```powershell
# Run on Chrome
mvn clean test -Dbrowser=chrome

# Run on Firefox
mvn clean test -Dbrowser=firefox

# Run Headless (No UI)
mvn clean test -Dbrowser=chrome -Dheadless=true
```

## 📊 Viewing Reports
To generate and view the Allure report locally:
```powershell
mvn allure:serve
```

## 🤖 CI/CD Integration
- **Jenkins**: Use the provided `Jenkinsfile`.
- **GitHub Actions**: Workflow is in `.github/workflows/main.yml`.
