#  Hospital Management System – End-to-End DevOps Project

##  Project Overview

This project focuses on implementing DevOps practices for a Java-based Hospital Management System. The main goal is to automate the application build, testing, security scanning, deployment, and monitoring processes using modern DevOps tools.

The existing Hospital Management System is integrated with a complete DevOps workflow using Docker, Jenkins, AWS, Terraform, Kubernetes, and monitoring tools.

## Project Objectives

- Automate application build and deployment using Jenkins.
- Containerize the application using Docker.
- Manage application and database containers using Docker Compose.
- Analyze code quality using SonarQube.
- Scan security vulnerabilities using Trivy.
- Provision AWS infrastructure using Terraform.
- Deploy and manage containers using Kubernetes.
- Monitor application and server performance using Prometheus and Grafana.

##  Technologies Used

| Category | Tools |
|---|---|
| Operating System | Linux / Ubuntu |
| Version Control | Git, GitHub |
| Programming Language | Java |
| Build Tool | Maven |
| Web Server | Apache Tomcat |
| Database | MySQL |
| Containerization | Docker |
| Container Management | Docker Compose |
| CI/CD | Jenkins |
| Code Quality | SonarQube |
| Security Scanning | Trivy |
| Cloud Platform | AWS |
| Infrastructure as Code | Terraform |
| Container Orchestration | Kubernetes |
| Monitoring | Prometheus, Grafana |

##  Project Architecture

```text
                 Developer
                     |
                     v
                 GitHub
                     |
                     v
                  Jenkins
                     |
          +----------+----------+
          |          |          |
          v          v          v
        Maven    SonarQube     Trivy
        Build    Analysis      Scan
          |
          v
       Docker Build
          |
          v
      Docker Image
          |
          v
      Docker Hub / ECR
          |
          v
      AWS Infrastructure
          |
       Terraform
          |
          v
       Kubernetes
          |
          v
  Hospital Management System
          |
          v
       MySQL Database
          |
          v
  Prometheus + Grafana
       Monitoring
```

##  Application Features

The Hospital Management System provides the following functionality:

- Patient Registration and Login
- Doctor Management
- Appointment Booking
- Patient Information Management
- Admin Dashboard
- Hospital Record Management

##  Project Structure

```text
Hospital_Management-System-HSM/
│
├── src/
├── pom.xml
├── README.md
├── Dockerfile
├── docker-compose.yml
├── .dockerignore
├── .gitignore
├── Jenkinsfile
│
├── scripts/
│   └── deploy.sh
│
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── providers.tf
│
├── k8s/
│   ├── deployment.yaml
│   ├── service.yaml
│   └── mysql.yaml
│
monitoring/
│
├── prometheus.yml
│
└── grafana/
    │
    ├── provisioning/
    │   ├── datasources/
    │   │   └── datasource.yml
    │   │
    │   └── dashboards/
    │       └── dashboard.yml
    │
    └── dashboards/
        └── hospital-dashboard.jsonl
```

##  DevOps Implementation Steps

### 1. Source Code Management – Git and GitHub

- Cloned the original Hospital Management System repository.
- Managed application source code using Git.
- Created a separate repository for DevOps implementation.
- Maintained project changes using Git commits and pushes.

### 2. Application Build – Maven

- Configured the Java application using Maven.
- Managed project dependencies through `pom.xml`.
- Built the application using Maven commands.
- Generated the WAR deployment package.

**Build command:**

```bash
mvn clean package
```

### 3. Containerization – Docker

- Created a Dockerfile for the Java application.
- Packaged the application with Apache Tomcat.
- Built a Docker image.
- Ran the application inside a Docker container.

**Commands:**

```bash
docker build -t hospital-management:v1 .
docker run -d -p 8080:8080 hospital-management:v1
```

### 4. Multi-Container Management – Docker Compose

- Configured application and MySQL containers.
- Connected the application to the MySQL database.
- Configured persistent database storage.
- Managed containers using Docker Compose.

**Command:**

```bash
docker compose up -d --build
```

### 5. CI/CD Pipeline – Jenkins

- Integrated Jenkins with GitHub.
- Created a Jenkinsfile.
- Automated source code checkout.
- Automated Maven build and testing.
- Automated Docker image creation and deployment.

### 6. Code Quality Analysis – SonarQube

- Integrated SonarQube with Jenkins.
- Analyzed Java source code.
- Identified code smells, bugs, and security hotspots.
- Evaluated code quality.

### 7. Security Scanning – Trivy

- Integrated Trivy for vulnerability scanning.
- Scanned Docker images.
- Identified security vulnerabilities in dependencies and packages.

### 8. Cloud Deployment – AWS

- Created cloud infrastructure using AWS EC2.
- Configured security groups.
- Deployed the containerized application on an AWS server.

### 9. Infrastructure as Code – Terraform

- Created Terraform configuration files.
- Automated AWS infrastructure provisioning.
- Managed infrastructure through Terraform commands.

**Commands:**

```bash
terraform init
terraform validate
terraform plan
terraform apply
```

### 10. Container Orchestration – Kubernetes

- Created Kubernetes Deployment configuration.
- Configured application replicas.
- Exposed the application using Kubernetes Services.
- Managed containers using Kubernetes commands.

**Commands:**

```bash
kubectl apply -f k8s/
kubectl get pods
kubectl get services
```

### 11. Monitoring – Prometheus and Grafana

- Configured Prometheus for collecting infrastructure metrics.
- Integrated Grafana for monitoring dashboards.
- Monitored server and container performance.
- Visualized application and infrastructure metrics.

##  CI/CD Workflow

1. Developer pushes new code to GitHub.
2. Jenkins detects the latest code changes.
3. Maven builds the application.
4. Unit tests are executed.
5. SonarQube analyzes code quality.
6. Trivy scans for vulnerabilities.
7. Docker builds the application image.
8. Image is pushed to Docker Hub or Amazon ECR.
9. Application is deployed to the target environment.
10. Prometheus and Grafana monitor the infrastructure.

##  Local Setup and Execution

### Prerequisites

Install the following tools:

- Git
- Java JDK
- Maven
- MySQL
- Apache Tomcat
- Docker Desktop

### Step 1: Clone Repository

```bash
git clone https://github.com/nishantbaul/Hospital-Management-System

### Step 2: Navigate to Project

```bash
cd Hospital_Management-System
```

### Step 3: Build Application

```bash
mvn clean package
```

### Step 4: Start Docker Containers

```bash
docker compose up -d --build
```

### Step 5: Access Application

```text
http://localhost:8080
```

*Note: Configure the MySQL schema, database credentials, and application connection settings before starting the application.*

##  Expected Project Outcomes

- Automated CI/CD pipeline.
- Containerized Java application.
- Automated cloud infrastructure provisioning.
- Improved code quality and security checks.
- Scalable application deployment.
- Centralized monitoring and performance tracking.

##  Future Enhancements

- Implement AWS EKS for managed Kubernetes.
- Configure HTTPS using an SSL certificate.
- Implement automated backup for MySQL.
- Add application log monitoring.
- Integrate email notifications into Jenkins.
- Implement advanced DevSecOps practices.

##  Author

**Nishant Baul**

Aspiring DevOps Engineer | AWS Cloud | Docker | Kubernetes | Jenkins

##  Disclaimer

This project is developed for learning and educational purposes. The original Hospital Management System source code is used as the application foundation, with additional DevOps configurations and automation implemented as part of this project.

---