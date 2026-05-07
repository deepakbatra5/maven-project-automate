pipeline {
    agent any

    environment {
        DOCKER_REGISTRY = credentials('docker-hub-credentials')
        DOCKER_USERNAME = "${DOCKER_REGISTRY_USR}"
        DOCKER_PASSWORD = "${DOCKER_REGISTRY_PSW}"
        IMAGE_NAME = "${DOCKER_USERNAME}/testautomationlive"
        BUILD_TAG = "${BUILD_NUMBER}"
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
                script {
                    echo "Checked out code from branch: ${env.GIT_BRANCH}"
                }
            }
        }

        stage('Build Docker Image') {
            steps {
                script {
                    echo "Building Docker image: ${IMAGE_NAME}:${BUILD_TAG}"
                    sh 'docker build -t ${IMAGE_NAME}:${BUILD_TAG} .'
                    sh 'docker tag ${IMAGE_NAME}:${BUILD_TAG} ${IMAGE_NAME}:latest'
                }
            }
        }

        stage('Run Tests') {
            steps {
                script {
                    echo "Running tests inside container..."
                    sh '''
                        docker run --rm ${IMAGE_NAME}:${BUILD_TAG}
                    '''
                }
            }
        }

        stage('Login to Docker Hub') {
            steps {
                script {
                    echo "Logging in to Docker Hub..."
                    sh '''
                        echo ${DOCKER_PASSWORD} | docker login -u ${DOCKER_USERNAME} --password-stdin
                    '''
                }
            }
        }

        stage('Push Image to Docker Hub') {
            when {
                branch 'main'
            }
            steps {
                script {
                    echo "Pushing image to Docker Hub..."
                    sh '''
                        docker push ${IMAGE_NAME}:${BUILD_TAG}
                        docker push ${IMAGE_NAME}:latest
                    '''
                }
            }
        }

        stage('Cleanup') {
            steps {
                script {
                    echo "Cleaning up Docker images..."
                    sh '''
                        docker rmi ${IMAGE_NAME}:${BUILD_TAG} || true
                        docker rmi ${IMAGE_NAME}:latest || true
                    '''
                }
            }
        }
    }

    post {
        success {
            echo "✓ Pipeline succeeded! Image available at: ${IMAGE_NAME}:${BUILD_TAG}"
        }
        failure {
            echo "✗ Pipeline failed!"
        }
        always {
            sh 'docker logout || true'
        }
    }
}

