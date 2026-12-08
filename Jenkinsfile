pipeline{
    agent any 
    tool {
        jdk 'JDK8'
        maven 'Maven3'
    }
    stages{
        stage('Checkout') {
            steps {
                checkout scm
            }
        }
        stage('Build') {
            steps {
                bat 'mvn clean package -DskipTests'
            }
        }
        stage('Test') {
            steps {
                bat 'mvn test'
            }
        }
        stage('Docker Build') {
            steps {
                bat 'docker build -t hospital-management:latest .'
            }
        }
        stage('Deploy') {
            steps {
                bat 'docker compose up -d'
            }
        }
    }
}