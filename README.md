
# Automated Web Application Deployment Using Docker, Jenkins, Kubernetes and AWS

## Project Overview

This project demonstrates an automated CI/CD pipeline for building, containerizing, and deploying a web application using DevOps tools and AWS.

Whenever code is pushed to GitHub, Jenkins retrieves the source code, builds a Docker image, pushes it to Docker Hub, and deploys the latest image to an AWS EC2 instance.

## Technologies Used

- **Git & GitHub** – Source code management
- **Jenkins** – CI/CD automation
- **Docker** – Application containerization
- **Docker Hub** – Docker image repository
- **Kubernetes & Minikube** – Local container orchestration and deployment practice
- **AWS EC2** – Cloud hosting
- **Linux (Amazon Linux 2023 / Ubuntu)** – Operating systems
- **Nginx** – Web server

## Architecture

```text
Developer
   |
   v
GitHub Repository
   |
   v
Jenkins CI/CD Pipeline
   |
   v
Build Docker Image
   |
   v
Push Image to Docker Hub
   |
   v
SSH into AWS EC2
   |
   v
Pull Latest Docker Image
   |
   v
Run Docker Container
   |
   v
Live Web Application
```

## CI/CD Pipeline Stages

1. **Checkout:** Jenkins retrieves source code from GitHub.
2. **Verify Files:** Checks that required application files exist.
3. **Build:** Creates a Docker image.
4. **Push:** Uploads the image to Docker Hub using Jenkins credentials.
5. **Deploy:** Connects to AWS EC2 over SSH, pulls the latest image, and starts the application container.

## AWS Deployment

- Cloud provider: AWS
- Service: Amazon EC2
- Operating system: Amazon Linux 2023
- Container runtime: Docker
- Web server: Nginx
- Application port: 80
- Container restart policy: unless-stopped

The application is accessible through the EC2 public IPv4 address over HTTP.

## Docker Hub Repository

[View Docker Hub Image](https://hub.docker.com/r/sunilkanamarlapudi/devops-webapp-project)

## GitHub Repository

[View Source Code](https://github.com/k-sunilkanamarlapudi/devops-webapp-project)

## Screenshots

### Jenkins Pipeline
![Jenkins Pipeline](screenshots/jenkins-pipeline.png)

### Kubernetes Deployment
![Kubernetes Deployment](screenshots/kubernetes-deployment.png)

### Docker Hub Repository
![Docker Hub Repository](screenshots/dockerhub-repository.png)

### Deployed Web Application
![Deployed Web Application](screenshots/deployed-webapp.png)

## Key Learnings

- Building automated CI/CD pipelines using Jenkins.
- Creating and publishing Docker images.
- Managing Jenkins credentials securely.
- Deploying Docker containers to AWS EC2.
- Connecting remote Linux servers through SSH.
- Practicing Kubernetes deployments using Minikube.
- Troubleshooting deployment and networking issues.

## Future Enhancements

- Deploy the application to Amazon EKS.
- Automate AWS infrastructure using Terraform.
- Add monitoring with Prometheus and Grafana.
- Integrate SonarQube for code quality.
- Configure HTTPS using a domain and SSL certificate.

## Cost and Security Notes

- AWS resources may incur charges depending on usage and account eligibility.
- Stop or terminate resources when they are no longer needed.
- Never commit private SSH keys, passwords, access tokens, or Jenkins credentials to GitHub.
- Restrict SSH access to trusted IP addresses.

## Author

DevOps Portfolio Project


