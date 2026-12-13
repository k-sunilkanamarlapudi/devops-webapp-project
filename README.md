# 🚀 Automated Web Application Deployment Using Docker, Jenkins, Kubernetes and AWS

## 📌 Project Overview

This project demonstrates an automated Continuous Integration and Continuous Deployment (CI/CD) pipeline for deploying a web application using modern DevOps tools.

The application is containerized using Docker, built and pushed to Docker Hub through Jenkins, and automatically deployed to a Kubernetes cluster using Minikube.

The project demonstrates source code management, automated builds, containerization, image publishing, Kubernetes deployment, scaling and self-healing.

**Project Status:** Successfully implemented and tested locally using Minikube.

---

## 🛠️ Technologies Used

| Technology       | Purpose                      |
| ---------------- | ---------------------------- |
| Git              | Version control              |
| GitHub           | Source code repository       |
| Jenkins          | CI/CD automation             |
| Docker           | Application containerization |
| Docker Hub       | Container image registry     |
| Kubernetes       | Container orchestration      |
| Minikube         | Local Kubernetes cluster     |
| kubectl          | Kubernetes management        |
| Nginx            | Web application server       |
| Ubuntu 24.04 LTS | Development environment      |
| WSL2             | Linux environment on Windows |

**Note:** AWS is a planned extension. The current deployment runs locally on Minikube.

---

## 🏗️ Project Architecture

```text
                 Developer
                     |
                     v
               GitHub Repository
                     |
                     v
                   Jenkins
                     |
             CI/CD Pipeline
                     |
          +----------+----------+
          |          |          |
          v          v          v
       Checkout   Verify     Docker Build
                               |
                               v
                          Docker Image
                               |
                               v
                           Docker Hub
                               |
                               v
                       Kubernetes Deployment
                               |
                               v
                          Minikube Cluster
                               |
                               v
                          Nginx Web Server
                               |
                               v
                          Web Application
```

### CI/CD Workflow

1. Developer updates application code.
2. Code is pushed to the GitHub repository.
3. Jenkins detects changes through Poll SCM.
4. Jenkins checks out the latest source code.
5. Jenkins verifies the required project files.
6. Jenkins builds a Docker image with a unique build number.
7. Jenkins pushes the image to Docker Hub.
8. Jenkins updates the Kubernetes Deployment.
9. Kubernetes performs a rolling update.
10. The updated application becomes available through the Kubernetes Service.

---

## ⚙️ Jenkins CI/CD Pipeline Stages

The Jenkins pipeline contains five stages:

| Stage                | Description                                            |
| -------------------- | ------------------------------------------------------ |
| Checkout             | Retrieves source code from GitHub                      |
| Verify Files         | Checks required application files                      |
| Build Docker Image   | Builds the Docker container image                      |
| Push to Docker Hub   | Publishes the image to Docker Hub                      |
| Deploy to Kubernetes | Updates the Kubernetes Deployment and verifies rollout |

### Automated Deployment

The pipeline uses Jenkins build numbers as Docker image tags.

Example:

```text
sunilkanamarlapudi/devops-webapp-project:11
```

This allows each Jenkins build to deploy a uniquely tagged image.

---

## 🐳 Docker Configuration

The application is containerized using an Nginx Alpine base image.

### Dockerfile

```dockerfile
FROM nginx:alpine

COPY app/ /usr/share/nginx/html/

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
```

### Build Docker Image

```bash
docker build -t devops-webapp:v1 .
```

### Run Docker Container

```bash
docker run -d -p 8080:80 --name my-webapp devops-webapp:v1
```

Open the application:

```text
http://localhost:8080
```

---

## ☸️ Kubernetes Deployment

The application is deployed using Kubernetes Deployment and Service YAML manifests.

### Deployment Features

- Deployment using YAML configuration.
- Replica management.
- Container resource requests and limits.
- Rolling updates.
- Automatic Pod recreation.
- NodePort service exposure.

### Deploy Application

```bash
kubectl apply -f kubernetes/
```

### Check Deployment

```bash
kubectl get deployments
kubectl get pods
kubectl get services
```

### Access Application

```bash
minikube service webapp --url
```

---

## 🔄 Kubernetes Scaling and Self-Healing

### Scaling

The application was tested with multiple replicas.

Scale to two replicas:

```bash
kubectl scale deployment webapp --replicas=2
```

Verify:

```bash
kubectl get pods
```

Scale back to one replica:

```bash
kubectl scale deployment webapp --replicas=1
```

### Self-Healing

A running application Pod was manually deleted to test Kubernetes self-healing.

```bash
kubectl delete pod <pod-name>
```

Kubernetes automatically created a replacement Pod through the Deployment's ReplicaSet.

Verify:

```bash
kubectl get pods
```

---

## 📸 Project Screenshots

### 1. Jenkins CI/CD Pipeline

All five pipeline stages completed successfully.



### 2. Kubernetes Deployment

Shows the running application Pod and Kubernetes resources.



### 3. Docker Hub Repository

Docker image repository and published image tags.



### 4. Deployed Web Application

The updated web application running successfully after automated deployment.



---

## 📁 Project Structure

```text
devops-project/
│
├── app/
│   ├── index.html
│   └── style.css
│
├── kubernetes/
│   ├── deployment.yaml
│   └── service.yaml
│
├── screenshots/
│   ├── jenkins-pipeline.png
│   ├── kubernetes-deployment.png
│   ├── dockerhub-repository.png
│   └── deployed-webapp.png
│
├── Dockerfile
│
└── README.md
```

---

## 🎯 Key Learning Outcomes

- Implemented an end-to-end Jenkins CI/CD pipeline.
- Integrated GitHub with Jenkins using Poll SCM.
- Built and published Docker images to Docker Hub.
- Automated Kubernetes application deployments.
- Implemented unique Docker image tags using Jenkins build numbers.
- Configured Kubernetes Deployments and NodePort Services.
- Tested Kubernetes scaling and self-healing.
- Successfully deployed updated application code automatically.
- Gained practical experience with Linux, Docker, Jenkins and Kubernetes.

---

## 🔗 Project Links

**GitHub Repository:**
[https://github.com/k-sunilkanamarlapudi/devops-webapp-project](https://github.com/k-sunilkanamarlapudi/devops-webapp-project)

**Docker Hub Repository:**
[https://hub.docker.com/r/sunilkanamarlapudi/devops-webapp-project](https://hub.docker.com/r/sunilkanamarlapudi/devops-webapp-project)

---

## 🚀 Future Enhancements

- Deploy the application to AWS using Amazon EKS.
- Configure AWS EC2 infrastructure.
- Integrate SonarQube for code quality analysis.
- Add Prometheus and Grafana monitoring.
- Implement Jenkins webhook integration.
- Configure Kubernetes Ingress and HTTPS.
- Implement infrastructure automation using Terraform.

---

## 👨‍💻 Author

**Sunil**

GitHub: [https://github.com/k-sunilkanamarlapudi](https://github.com/k-sunilkanamarlapudi)

---

⭐ If you find this project useful, feel free to explore the repository and its implementation.

**Note:** This is a hands-on DevOps learning project. The current CI/CD pipeline and Kubernetes deployment have been successfully tested using Minikube on Ubuntu WSL2. AWS deployment is planned but has not yet been implemented.

