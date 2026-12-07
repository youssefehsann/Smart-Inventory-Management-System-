# Smart Inventory Management System (Stockwise)

A microservices-based inventory management platform designed to manage products, warehouses, stock movements, suppliers, notifications, and reports. The project demonstrates DevOps practices including Docker, Jenkins, Kubernetes, Ansible, Terraform, and monitoring.

## Project Information

| Field | Details |
|---|---|
| Project Name | Smart Inventory Management System |
| Project Type | Team Project |
| Track | Digital Egypt Pioneers Initiative (DEPI) - DevOps |
| Instructor | Ahmed Gamil |
| Repository | https://github.com/youssefehsann/Smart-Inventory-Management-System- |
| Team Members | Youssef Ahmed Ehsan Mohamed, Mahmoud Ahmed Mohamed Sayed |

## Project Idea

The project provides a centralized platform for inventory management. It allows users to manage products, categories, suppliers, warehouses, stock quantities, stock transfers, low-stock alerts, and business reports.

The application uses a microservices architecture. The DevOps implementation focuses on containerization, automation, orchestration, infrastructure as code, continuous integration, and monitoring.

## Team Members

| Member | Roles & Responsibilities |
|---|---|
| Youssef Ahmed Ehsan Mohamed | Project coordination, Docker, Docker Compose, Jenkins, Kubernetes, application integration, and overall DevOps implementation |
| Mahmoud Ahmed Mohamed Sayed | Ansible, Terraform, Prometheus, Grafana, and monitoring implementation |

## Work Plan

| Phase | Description | Status |
|---|---|---|
| 1 | Application architecture and microservices | Completed |
| 2 | Dockerfiles and containerization | Completed |
| 3 | Docker Compose deployment | Completed |
| 4 | Docker Hub image publishing | Completed |
| 5 | Jenkins CI pipeline | Implemented |
| 6 | Kubernetes deployment and orchestration | Implemented |
| 7 | Ansible configuration management | Implemented and syntax-checked |
| 8 | Terraform infrastructure as code | Implemented and validated |
| 9 | Prometheus and Grafana monitoring | Implemented |
| 10 | Documentation and presentation | In progress |

## Technology Stack

- **Frontend:** React, TypeScript, Vite
- **Backend:** Node.js, TypeScript, microservices
- **Database:** PostgreSQL
- **Caching and Messaging:** Redis
- **Containerization:** Docker and Docker Compose
- **Container Registry:** Docker Hub
- **CI/CD:** Jenkins
- **Orchestration:** Kubernetes
- **Configuration Management:** Ansible
- **Infrastructure as Code:** Terraform
- **Monitoring:** Prometheus, Grafana, Node Exporter, cAdvisor
- **Web Server:** Nginx

## System Architecture

The system consists of six backend services:

| Service | Port | Responsibility |
|---|---:|---|
| API Gateway | 4000 | Routes requests to backend services |
| Authentication | 4001 | Login, authentication, and user management |
| Catalog | 4002 | Products, categories, and suppliers |
| Inventory | 4003 | Warehouses, stock, and stock movements |
| Notifications | 4004 | Low-stock alerts and notifications |
| Reporting | 4005 | Reports, statistics, and CSV exports |
| Web Application | 80 (Docker Compose) | User interface |

PostgreSQL provides persistent data storage, while Redis supports caching and background jobs.

## DevOps Implementation

### Docker
- Created Dockerfiles for the frontend and backend services.
- Built production container images.
- Used Docker Compose to run the application and supporting services.

### Docker Hub
- Published the application service images under the Docker Hub account `ehsooo`.

### Jenkins
- Configured a Jenkins pipeline for build and test automation.
- Included production image build and Docker Hub publishing stages.
- Added an optional Kubernetes deployment stage.

### Kubernetes
- Created Deployments and Services for the application components.
- Configured PostgreSQL and Redis with PersistentVolumeClaims.
- Added application configuration using ConfigMaps and Secrets.
- Deployed the application to a local Kubernetes cluster.

### Ansible
- Created an Ansible playbook to install Docker and deploy the application stack on a Linux server.
- Playbook syntax validation completed.
- Remote server deployment has not been performed.

### Terraform
- Created Terraform configuration for AWS networking, EC2, security groups, and S3.
- Terraform formatting and validation completed.
- AWS infrastructure has not been provisioned.

### Monitoring
- Configured Prometheus to scrape application metrics.
- Configured Grafana with a pre-provisioned dashboard.
- Added Node Exporter and cAdvisor to the monitoring stack.

## Key Performance Indicators (KPIs)

The following are project targets and implementation checks. They are not claims of measured production performance.

| KPI | Target |
|---|---|
| Application containerization | 7 application images |
| Kubernetes deployment | All 9 application and infrastructure deployments ready |
| Backend monitoring coverage | 6 backend services configured as Prometheus targets |
| Persistent storage | PostgreSQL and Redis persistent volumes configured |
| CI automation | Build and test stages configured in Jenkins |
| Infrastructure validation | Terraform configuration passes validation |
| Configuration automation | Ansible playbook passes syntax validation |
| Documentation | Project architecture, implementation, and team responsibilities documented |

## Project Files

```text
Smart-Inventory-Management-System/
│
├── apps/
│   └── web/
├── services/
│   ├── api-gateway/
│   ├── auth-service/
│   ├── catalog-service/
│   ├── inventory-service/
│   ├── notification-service/
│   └── reporting-service/
├── packages/
├── database/
├── docker-compose.prod.yaml
├── docker-compose.yaml
├── Dockerfile.dev
├── Jenkinsfile
├── ansible/
├── terraform/
├── k8s/
│   ├── api-gateway/
│   ├── auth-service/
│   ├── catalog-service/
│   ├── inventory-service/
│   ├── notification-service/
│   ├── postgres/
│   ├── redis/
│   ├── reporting-service/
│   └── web/
├── monitoring/
│   └── grafana/
├── scripts/
├── tests/
└── docs/
    ├── api.md
    ├── architecture.md
    ├── WINDOWS_SETUP.md
    ├── PROJECT_DOCUMENTATION.md
    └── screenshots/


Running the Project
Docker Compose
docker compose -f docker-compose.prod.yaml up -d --build


- Application: http://localhost
- Grafana: http://localhost:3000
- Prometheus: http://localhost:9090
Kubernetes
The Kubernetes manifests are available in the k8s/ directory. Apply the configuration, database, cache, migration, application, and web resources in the required dependency order.

The local Kubernetes application is exposed through the configured web service.
Screenshots
Project screenshots will be added to docs/screenshots/, including:
- Application dashboard
- Docker containers
- Jenkins pipeline
- Kubernetes deployments and pods
- Prometheus targets
- Grafana dashboard
- Ansible and Terraform validation
Additional Documentation
- Project Documentation
- System Architecture
- API Documentation
- Windows Setup Guide
Important Implementation Notes
- The project has been deployed and tested locally using Docker and Kubernetes.
- Terraform has been validated locally; AWS resources have not been created.
- Ansible has passed syntax validation; remote deployment has not been executed.
- Monitoring components are configured for the local demonstration environment.
- This is an educational DevOps project and is not presented as a hardened production deployment.
License
MIT License.
