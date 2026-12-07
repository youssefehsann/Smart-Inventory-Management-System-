
pipeline {
    agent any

    parameters {
        booleanParam(
            name: 'DEPLOY_TO_K8S',
            defaultValue: false,
            description: 'Enable to deploy and verify rollouts on the configured Kubernetes cluster'
        )
    }

    environment {
        DOCKER_USER = 'ehsooo'
        IMAGE_TAG = "${BUILD_NUMBER}"
    }

    stages {
        stage('Build & Test') {
            steps {
                sh 'docker build -t smart-inventory-test:${BUILD_NUMBER} -f Dockerfile.dev .'
                sh 'docker run --rm -e CI=true smart-inventory-test:${BUILD_NUMBER} sh -c "npm run build && npm test"'
            }
        }

        stage('Build Production Images') {
            steps {
                sh '''
                    docker build -t ${DOCKER_USER}/smart-inventory-api:${BUILD_NUMBER} -t ${DOCKER_USER}/smart-inventory-api:latest -f services/api-gateway/Dockerfile .
                    docker build -t ${DOCKER_USER}/smart-inventory-auth:${BUILD_NUMBER} -t ${DOCKER_USER}/smart-inventory-auth:latest -f services/auth-service/Dockerfile .
                    docker build -t ${DOCKER_USER}/smart-inventory-catalog:${BUILD_NUMBER} -t ${DOCKER_USER}/smart-inventory-catalog:latest -f services/catalog-service/Dockerfile .
                    docker build -t ${DOCKER_USER}/smart-inventory-inventory:${BUILD_NUMBER} -t ${DOCKER_USER}/smart-inventory-inventory:latest -f services/inventory-service/Dockerfile .
                    docker build -t ${DOCKER_USER}/smart-inventory-notification:${BUILD_NUMBER} -t ${DOCKER_USER}/smart-inventory-notification:latest -f services/notification-service/Dockerfile .
                    docker build -t ${DOCKER_USER}/smart-inventory-reporting:${BUILD_NUMBER} -t ${DOCKER_USER}/smart-inventory-reporting:latest -f services/reporting-service/Dockerfile .
                    docker build -t ${DOCKER_USER}/smart-inventory-client:${BUILD_NUMBER} -t ${DOCKER_USER}/smart-inventory-client:latest -f apps/web/Dockerfile .
                '''
            }
        }

        stage('Push Images to Docker Hub') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-creds',
                    usernameVariable: 'DH_USER',
                    passwordVariable: 'DH_TOKEN'
                )]) {
                    sh '''
                        echo "$DH_TOKEN" | docker login -u "$DH_USER" --password-stdin

                        for svc in api auth catalog inventory notification reporting client; do
                            docker push --quiet ${DOCKER_USER}/smart-inventory-${svc}:${BUILD_NUMBER}
                            docker push --quiet ${DOCKER_USER}/smart-inventory-${svc}:latest
                        done

                        docker logout
                    '''
                }
            }
        }

        stage('Deploy to Kubernetes') {
            when {
                expression { params.DEPLOY_TO_K8S }
            }
            steps {
                sh '''
                    kubectl apply -f k8s/configmap.yaml -f k8s/secret.yaml -f k8s/postgres.yaml -f k8s/redis.yaml
                    kubectl wait --for=condition=ready pod -l app=postgres --timeout=120s
                    kubectl wait --for=condition=ready pod -l app=redis --timeout=120s

                    kubectl delete job db-migrate-seed --ignore-not-found
                    kubectl apply -f k8s/db-init-job.yaml
                    kubectl wait --for=condition=complete job/db-migrate-seed --timeout=120s

                    kubectl apply -f k8s/services.yaml -f k8s/web.yaml -f k8s/hpa.yaml -f k8s/monitoring.yaml

                    kubectl set image deployment/api-gateway api-gateway=${DOCKER_USER}/smart-inventory-api:${BUILD_NUMBER}
                    kubectl set image deployment/auth-service auth-service=${DOCKER_USER}/smart-inventory-auth:${BUILD_NUMBER}
                    kubectl set image deployment/catalog-service catalog-service=${DOCKER_USER}/smart-inventory-catalog:${BUILD_NUMBER}
                    kubectl set image deployment/inventory-service inventory-service=${DOCKER_USER}/smart-inventory-inventory:${BUILD_NUMBER}
                    kubectl set image deployment/notification-service notification-service=${DOCKER_USER}/smart-inventory-notification:${BUILD_NUMBER}
                    kubectl set image deployment/reporting-service reporting-service=${DOCKER_USER}/smart-inventory-reporting:${BUILD_NUMBER}
                    kubectl set image deployment/web web=${DOCKER_USER}/smart-inventory-client:${BUILD_NUMBER}

                    for dep in api-gateway auth-service catalog-service inventory-service notification-service reporting-service web; do
                        kubectl rollout status deployment/${dep} --timeout=120s
                    done
                '''
            }
        }
    }

    post {
        success {
            echo 'CI/CD pipeline completed successfully!'
        }
        failure {
            echo 'CI/CD pipeline failed. Check the stage logs.'
        }
    }
}
