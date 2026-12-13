 # Automated Web Application Deployment Using Docker, Jenkins, Kubernetes and AWS

## Project Overview

This project demonstrates an automated CI/CD pipeline for deploying a web application using modern DevOps tools.

The application is containerized using Docker, built and pushed to Docker Hub through Jenkins, and automatically deployed to a Kubernetes cluster using Minikube.

## Technologies Used

- **Git & GitHub** – Source code management
- **Docker** – Application containerization
- **Docker Hub** – Container image registry
- **Jenkins** – Continuous Integration and Continuous Deployment
- **Kubernetes** – Container orchestration
- **Minikube** – Local Kubernetes environment
- **Ubuntu 24.04 LTS (WSL2)** – Development environment

## Architecture

GitHub → Jenkins → Docker Build → Docker Hub → Kubernetes → Web Browser

## CI/CD Pipeline Stages

1. **Checkout:** Jenkins retrieves source code from GitHub.
2. **Verify Files:** Checks that required project files exist.
3. **Build Docker Image:** Builds a Docker image using the Dockerfile.
4. **Push to Docker Hub:** Publishes the image to Docker Hub.
5. **Deploy to Kubernetes:** Updates the Kubernetes Deployment and verifies rollout completion.

## Kubernetes Features Demonstrated

- Deployment using YAML manifests
- NodePort service exposure
- Application scaling
- Automatic pod recreation after pod deletion
- Rolling deployment updates

## Project Structure

```text
devops-project/
├── app/
│   ├── index.html
│   └── style.css
├── kubernetes/
│   ├── deployment.yaml
│   └── service.yaml
├── screenshots/
├── scripts/
├── Dockerfile
└── README.md
```

## Running the Application

### Build Docker Image

```bash
docker build -t devops-webapp:v1 .
```

### Run Docker Container

```bash
docker run -d -p 8080:80 --name my-webapp devops-webapp:v1
```

Open [http://localhost:8080](http://localhost:8080) in your browser.

### Deploy to Kubernetes

```bash
kubectl apply -f kubernetes/
```

Check deployment:

```bash
kubectl get deployments
kubectl get pods
kubectl get services
```

Access the application:

```bash
minikube service webapp --url
```

## Project Outcomes

- Implemented an automated Jenkins CI/CD pipeline.
- Built and published Docker images.
- Automated Kubernetes deployments.
- Demonstrated Kubernetes scaling and self-healing.
- Verified automatic deployment following GitHub code changes.

## Note

This is a learning and portfolio project. Kubernetes deployment was demonstrated locally using Minikube on Ubuntu WSL2. AWS deployment is a planned extension and is not yet implemented.

