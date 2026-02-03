pipeline {
    agent any

    environment {
        GRID_URL = "http://selenium-hub:4444/wd/hub"
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Setup Infrastructure') {
            steps {
                sh 'docker-compose up -d selenium-hub chrome-node firefox-node'
                // Wait for grid to be ready
                sleep 10
            }
        }

        stage('Build & Test') {
            steps {
                script {
                    // Run tests using the test-runner service
                    sh 'docker-compose up --build --exit-code-from test-runner'
                }
            }
        }
    }

    post {
        always {
            // Generate Allure Report
            allure includeProperties: false, jdk: '', results: [[path: 'target/allure-results']]
            
            // Clean up infrastructure
            sh 'docker-compose down'
        }
        failure {
            echo "Pipeline Failed! Sending notification..."
            // slackSend channel: '#automation', message: "Build Failed: ${env.BUILD_URL}"
        }
    }
}
