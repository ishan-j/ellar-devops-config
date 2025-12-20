pipeline {
    agent any
    environment {
        DOCKER_REGISTRY = "IshanJ10"
    }
    stages {
        stage('Cleanup') {
            steps { deleteDir() }
        }
        stage('Checkout Source & DevOps') {
            steps {
                dir('src-frontend') { git 'https://github.com/ishan-j/ellar-frontend.git' }
                dir('src-backend') { git 'https://github.com/ishan-j/ellar-backend.git' }
                dir('devops') { git 'https://github.com/ishan-j/ellar-devops-config.git' }
            }
        }
        stage('Build & Push Images') {
            steps {
                sh "docker build -t ${DOCKER_REGISTRY}/my-frontend:latest -f devops/Dockerfiles/frontend.Dockerfile src-frontend"
                sh "docker build -t ${DOCKER_REGISTRY}/my-backend:latest -f devops/Dockerfiles/backend.Dockerfile src-backend"
                // In a real pipeline, you would 'docker push' here
            }
        }
    }
}
