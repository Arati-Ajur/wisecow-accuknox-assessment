# Wisecow - AccuKnox DevOps Assessment

A containerized Wisecow application deployed using Docker and Kubernetes with HTTPS/TLS support and health monitoring scripts.

## Project Features

- Dockerized Wisecow application
- Kubernetes Deployment and Service
- NGINX Ingress Controller
- HTTPS communication using TLS
- System health monitoring
- Application health checker

## Technology Stack

- Ubuntu Linux
- Docker
- Kubernetes
- Kind
- kubectl
- NGINX Ingress
- Bash
- Git and GitHub

## Project Structure

    wisecow/
    ├── Dockerfile
    ├── README.md
    ├── wisecow.sh
    ├── k8s/
    │   ├── deployment.yaml
    │   ├── service.yaml
    │   └── ingress.yaml
    └── scripts/
        ├── system_health.sh
        └── application_health.sh

## Docker

Build the image:

    docker build -t wisecow:1.0 .

Run the container:

    docker run -d --name wisecow-app -p 4499:4499 wisecow:1.0

Test:

    curl http://localhost:4499

## Kubernetes

Load the image into Kind:

    kind load docker-image wisecow:1.0 --name wisecow-cluster

Deploy:

    kubectl apply -f k8s/deployment.yaml
    kubectl apply -f k8s/service.yaml

Check:

    kubectl get pods
    kubectl get services

## TLS Configuration

Generate a self-signed certificate and create a Kubernetes TLS secret.

    kubectl create secret tls wisecow-tls --cert=certs/tls.crt --key=certs/tls.key

Apply Ingress:

    kubectl apply -f k8s/ingress.yaml

For local HTTPS testing:

    kubectl port-forward -n ingress-nginx service/ingress-nginx-controller 8443:443

    curl -k --resolve wisecow.local:8443:127.0.0.1 https://wisecow.local:8443/

Note: The certificate is self-signed and intended for assessment testing.

## Health Monitoring Scripts

System health:

    ./scripts/system_health.sh

Application health:

    ./scripts/application_health.sh

The application health checker expects the local HTTPS Ingress port-forward to be running.

## CI/CD Pipeline

GitHub Actions automates the application build and deployment.

1. A push to the main branch triggers the workflow.
2. Docker image is built and pushed to Docker Hub.
3. The self-hosted GitHub Actions runner deploys the new image to Kubernetes.
4. Kubernetes rollout status is checked to verify deployment.

Required GitHub repository secrets:

- DOCKERHUB_USERNAME
- DOCKERHUB_TOKEN

## Security

- Application container runs as a non-root user.
- TLS private keys and generated certificates are excluded from Git.
- TLS credentials are stored in a Kubernetes Secret.
