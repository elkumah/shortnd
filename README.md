# Shortnd

### An End-to-End DevSecOps, Platform Engineering and Site Reliability Project

Shortnd is a cloud-native URL shortening platform built to demonstrate how an application can be engineered, secured, deployed, monitored and operated on AWS.

The project combines backend development, Infrastructure as Code, containerization, continuous integration, continuous deployment, cloud security, Kubernetes orchestration, observability and operational recovery.

Rather than focusing exclusively on application functionality, Shortnd demonstrates the engineering decisions and operational practices involved in building and operating a secure cloud-native platform.

---

## Engineering Highlights

- Built a FastAPI application backed by PostgreSQL.
- Implemented a layered backend architecture.
- Containerized the application using Docker.
- Provisioned AWS infrastructure using Terraform.
- Deployed the application to Amazon EKS.
- Automated CI/CD using GitHub Actions.
- Integrated automated testing and dependency scanning.
- Implemented container vulnerability scanning with Trivy.
- Generated a CycloneDX Software Bill of Materials (SBOM).
- Implemented keyless AWS authentication using GitHub OIDC.
- Provisioned a self-hosted deployment runner inside AWS.
- Implemented Kubernetes RBAC.
- Configured application resource requests, limits and namespace quotas.
- Implemented metrics collection, dashboards and alerting.
- Integrated centralized logging using Loki and Grafana Alloy.
- Validated Kubernetes deployment rollback and recovery.

---

## Table of Contents

- [Project Overview](#project-overview)
- [Problem Statement](#problem-statement)
- [High-Level Architecture](#high-level-architecture)
- [Technology Stack](#technology-stack)
- [Application Architecture](#application-architecture)
- [Application Features](#application-features)
- [Repository Structure](#repository-structure)
- [AWS Infrastructure](#aws-infrastructure)
- [Containerization](#containerization)
- [Kubernetes Deployment](#kubernetes-deployment)
- [CI/CD Pipeline](#cicd-pipeline)
- [Self-Hosted Deployment Runner](#self-hosted-deployment-runner)
- [Security Architecture](#security-architecture)
- [Testing Strategy](#testing-strategy)
- [Observability](#observability)
- [Deployment Rollback](#deployment-rollback)
- [Engineering Challenges and Solutions](#engineering-challenges-and-solutions)
- [Local Development](#local-development)
- [Troubleshooting](#troubleshooting)
- [Future Improvements](#future-improvements)
- [Project Status](#project-status)
- [Author](#author)

---

# Project Overview

Shortnd provides a URL shortening service that accepts a long URL, generates a unique short code and redirects users to the original destination when the shortened URL is requested.

While the application itself is intentionally simple, the infrastructure and delivery platform are designed to explore real-world DevOps, DevSecOps, Platform Engineering and Site Reliability Engineering responsibilities.

The project focuses on:

- Application reliability.
- Infrastructure reproducibility.
- Automated software delivery.
- Secure cloud authentication.
- Deployment traceability.
- Vulnerability management.
- Operational visibility.
- Failure detection.
- Deployment recovery.
- Resource governance.

The application acts as a practical workload around which a cloud-native engineering platform is built.

## Project Objectives

The primary objectives are to:

1. Build a maintainable backend application.
2. Package the application into a reproducible container image.
3. Provision cloud infrastructure declaratively.
4. Automate application quality and security checks.
5. Establish controlled access to AWS and Kubernetes.
6. Automate deployment to Amazon EKS.
7. Monitor application and infrastructure behavior.
8. Detect operational issues through alerts.
9. Collect and investigate application logs.
10. Validate recovery through deployment rollback.

---

# Problem Statement

Modern applications require more than functional application code.

They also require mechanisms for:

- Consistent deployment.
- Infrastructure provisioning.
- Dependency management.
- Security validation.
- Credential management.
- Runtime monitoring.
- Incident investigation.
- Controlled recovery.

Shortnd explores how these responsibilities can be integrated into a single cloud-native engineering project.

The URL shortener serves as a realistic application workload while the surrounding platform demonstrates the practices required to build, deliver and operate software in a cloud environment.

---

# High-Level Architecture

The platform consists of several interconnected layers:

1. Source control.
2. Continuous integration.
3. Security validation.
4. Container image management.
5. Cloud infrastructure.
6. Kubernetes orchestration.
7. Application runtime.
8. Database persistence.
9. Monitoring and logging.
10. Deployment recovery.

```mermaid
flowchart TD

    DEV[Developer] --> GH[GitHub Repository]

    GH --> CI[GitHub Actions CI/CD]

    CI --> TEST[Linting and Automated Testing]
    CI --> DEP[Dependency Scanning]

    TEST --> BUILD[Docker Image Build]
    DEP --> BUILD

    BUILD --> SCAN[Trivy Security Scan and SBOM]
    SCAN --> ECR[Amazon ECR]

    CI --> TF[Terraform Validation]
    TF --> AWS[AWS Infrastructure]

    CI --> RUNNER[Self-hosted Deployment Runner]

    ECR --> RUNNER
    RUNNER --> EKS[Amazon EKS]

    EKS --> API[Shortnd API Pods]
    API --> RDS[Amazon RDS PostgreSQL]

    USER[Client] --> ALB[AWS Application Load Balancer]
    ALB --> API

    API --> PROM[Prometheus]
    EKS --> PROM

    PROM --> GRAFANA[Grafana]
    PROM --> ALERT[Alertmanager]

    EKS --> ALLOY[Grafana Alloy]
    ALLOY --> LOKI[Loki]
    LOKI --> GRAFANA
```

Additional architecture documentation is available in:

[Architecture Documentation](docs/architecture.md)

---

# Technology Stack

## Application Engineering

| Technology | Purpose                           |
| ---------- | --------------------------------- |
| Python     | Application programming language  |
| FastAPI    | REST API development              |
| PostgreSQL | Relational database               |
| SQLAlchemy | Object-relational mapping         |
| Alembic    | Database schema migrations        |
| Pydantic   | Data validation and configuration |
| Pytest     | Automated testing                 |

## DevOps and Platform Engineering

| Technology     | Purpose                                         |
| -------------- | ----------------------------------------------- |
| Docker         | Application containerization                    |
| Docker Compose | Local development                               |
| Kubernetes     | Container orchestration                         |
| Helm           | Kubernetes package management                   |
| Terraform      | Infrastructure as Code                          |
| GitHub Actions | CI/CD automation                                |
| Linux          | Infrastructure and runner operating environment |

## AWS Cloud Infrastructure

| Service                      | Purpose                        |
| ---------------------------- | ------------------------------ |
| Amazon VPC                   | Network isolation              |
| Amazon EKS                   | Managed Kubernetes             |
| Amazon EC2                   | Self-hosted deployment runner  |
| Amazon ECR                   | Container image registry       |
| Amazon RDS                   | Managed relational database    |
| AWS IAM                      | Identity and access management |
| AWS OIDC                     | Federated authentication       |
| AWS Systems Manager          | Instance administration        |
| AWS Load Balancer Controller | Application traffic routing    |
| Amazon EBS CSI Driver        | Kubernetes storage integration |

## DevSecOps

| Technology      | Purpose                                  |
| --------------- | ---------------------------------------- |
| Trivy           | Container vulnerability scanning         |
| CycloneDX       | Software Bill of Materials               |
| GitHub OIDC     | Keyless AWS authentication               |
| AWS IAM         | Cloud authorization                      |
| Kubernetes RBAC | Cluster resource authorization           |
| Terraform       | Reproducible infrastructure provisioning |

## Observability

| Technology         | Purpose                         |
| ------------------ | ------------------------------- |
| Prometheus         | Metrics collection              |
| Grafana            | Visualization and investigation |
| Alertmanager       | Alert routing                   |
| Loki               | Centralized log aggregation     |
| Grafana Alloy      | Telemetry collection            |
| ServiceMonitor     | Application metrics discovery   |
| PrometheusRule     | Alert definitions               |
| kube-state-metrics | Kubernetes resource metrics     |
| Node Exporter      | Infrastructure metrics          |

---

# Application Architecture

The backend follows a layered architecture to separate application responsibilities.

## Architecture Layers

| Layer               | Responsibility                  |
| ------------------- | ------------------------------- |
| API Layer           | HTTP requests and responses     |
| Schema Layer        | Request and response validation |
| Service Layer       | Business logic                  |
| Repository Layer    | Database operations             |
| Model Layer         | Database entity definitions     |
| Database Layer      | Persistent storage              |
| Configuration Layer | Environment-based settings      |

```mermaid
flowchart TD

    CLIENT[HTTP Client] --> API[FastAPI Routes]

    API --> SCHEMA[Pydantic Schemas]

    API --> SERVICE[Service Layer]

    SERVICE --> REPO[Repository Layer]

    REPO --> MODEL[SQLAlchemy Models]

    MODEL --> DB[(PostgreSQL)]

    CONFIG[Application Configuration] --> API
    CONFIG --> SERVICE
    CONFIG --> DB
```

## Design Principles

### Separation of Concerns

HTTP handling, business logic and database operations are separated into distinct responsibilities.

### Maintainability

Application components can be updated independently as requirements evolve.

### Testability

Separating business logic from database access makes application behavior easier to test.

### Configuration Management

Environment-based configuration allows the same application to operate across different environments without modifying application source code.

### Database Evolution

Alembic manages database schema changes through version-controlled migrations.

---

# Application Features

Shortnd implements the core functionality of a URL shortening service.

## Core Capabilities

- URL shortening.
- Unique short-code generation.
- Collision detection.
- Redirecting shortened URLs.
- Request validation.
- Persistent URL storage.
- Database migrations.
- Application logging.
- Health monitoring.
- Prometheus-compatible application metrics.
- Automated testing.

## API Endpoints

| Method | Endpoint        | Purpose                      |
| ------ | --------------- | ---------------------------- |
| POST   | `/shorten/`     | Create a shortened URL       |
| GET    | `/{short_code}` | Redirect to the original URL |
| GET    | `/health`       | Application health endpoint  |

## Short-Code Generation

The application generates short codes using Python's secure random token generation capabilities.

The URL service checks for collisions and retries generation when necessary before persisting a new mapping.

## Data Validation

Application schemas validate incoming request data before it is processed by the business logic.

## Database Migrations

Database schema changes are managed through Alembic rather than relying exclusively on manual database modifications.

---

# Repository Structure

```text
shortnd/
├── .github/
│   └── workflows/
│       └── ci.yml
│
├── api/
│   ├── alembic/
│   ├── app/
│   ├── tests/
│   ├── alembic.ini
│   ├── pyproject.toml
│   ├── pytest.ini
│   └── requirements.txt
│
├── docs/
│   ├── architecture.md
│   └── images/
│
├── k8s/
│   ├── monitoring/
│   │   ├── alloy/
│   │   ├── loki/
│   │   ├── monitoring-values.yaml
│   │   ├── shortnd-alerts.yml
│   │   └── shortnd-servicemonitor.yaml
│   ├── rbac/
│   ├── storage/
│   ├── configmap.yml
│   ├── deployment.yml
│   ├── limit-range.yml
│   ├── migration-job.yml
│   ├── namespace.yml
│   ├── resource-quota.yml
│   ├── service.yml
│   ├── service-account.yml
│   └── shortnd-ingress.yml
│
├── kube-prometheus-stack/
│
├── terraform-aws/
│   ├── networking/
│   ├── backend.tf
│   ├── ecr.tf
│   ├── ecr-lifecycle.tf
│   ├── eks.tf
│   ├── eks-addons.tf
│   ├── eks-alb-ingress.tf
│   ├── eks-api-secrets-iam.tf
│   ├── eks-ebs-csi-iam.tf
│   ├── eks-node-iam.tf
│   ├── eks-oidc.tf
│   ├── github-action-role.tf
│   ├── github-actions-ecr.tf
│   ├── github-actions-eks.tf
│   ├── github-oidc.tf
│   ├── github-runner.tf
│   ├── iam.tf
│   ├── networking.tf
│   ├── node_group.tf
│   ├── provider.tf
│   ├── rds.tf
│   ├── variables.tf
│   └── versions.tf
│
├── .env.example
├── .gitignore
├── Dockerfile
├── docker-compose.yml
├── TROUBLESHOOTING.md
└── README.md
```

Terraform-generated state files, execution plans and local environment files are excluded from version control.

---

# AWS Infrastructure

The AWS infrastructure is provisioned using Terraform.

Infrastructure definitions are maintained in the `terraform-aws/` directory.

## Infrastructure Components

### Networking

- Amazon VPC.
- Public and private subnets.
- Internet Gateway.
- NAT Gateway.
- Route tables.
- Security groups.
- Network connectivity for application and deployment workloads.

### Amazon EKS

Amazon EKS provides the Kubernetes control plane and application orchestration environment.

The infrastructure includes configuration for:

- EKS cluster.
- Managed worker nodes.
- EKS add-ons.
- OIDC integration.
- Node IAM permissions.
- AWS Load Balancer Controller.
- EBS CSI Driver.
- Application secrets access.

### Amazon ECR

Amazon Elastic Container Registry stores application container images.

Images are associated with unique deployment identifiers to improve traceability.

An ECR lifecycle configuration is included to support container image retention management.

### Amazon RDS

Amazon RDS provides managed relational database infrastructure for application persistence.

### IAM

IAM resources separate responsibilities for:

- EKS worker nodes.
- GitHub Actions.
- Application workload access.
- Load balancer integration.
- Storage integration.
- Container image publishing.
- Kubernetes deployment.

## Infrastructure Design

```mermaid
flowchart TD

    AWS[AWS Account] --> VPC[Amazon VPC]

    VPC --> PUBLIC[Public Subnets]
    VPC --> PRIVATE[Private Subnets]

    PUBLIC --> ALB[Application Load Balancer]
    PUBLIC --> NAT[NAT Gateway]

    PRIVATE --> EKS[EKS Worker Nodes]
    PRIVATE --> RUNNER[Self-hosted Runner]
    PRIVATE --> RDS[(Amazon RDS)]

    EKS --> PODS[Shortnd API Pods]

    ECR[Amazon ECR] --> EKS

    PODS --> RDS

    GHA[GitHub Actions] --> OIDC[OIDC Authentication]

    OIDC --> IAM[AWS IAM Roles]

    IAM --> ECR
    IAM --> RUNNER
```

## Infrastructure as Code Benefits

Using Terraform provides:

- Repeatable infrastructure provisioning.
- Version-controlled infrastructure definitions.
- Consistent resource configuration.
- Improved infrastructure review.
- Reduced manual configuration.
- Reproducible deployment environments.
- Infrastructure change traceability.

---

# Containerization

The Shortnd API is packaged using Docker.

Containerization provides a consistent runtime environment across development, testing and deployment.

## Containerization Objectives

- Reproducible application builds.
- Consistent application dependencies.
- Portable deployment artifacts.
- Environment-independent application packaging.
- Integration with automated security scanning.
- Simplified Kubernetes deployment.

The application image is built from the repository's root `Dockerfile`.

Docker Compose provides the local application and database environment.

## Local Container Architecture

```mermaid
flowchart LR

    CLIENT[Client] --> API[API Container]

    API --> DB[(PostgreSQL Container)]

    subgraph Docker Compose
        API
        DB
    end
```

## Container Image Traceability

Deployment image tags combine:

- Git commit SHA.
- GitHub Actions run attempt.

This allows deployed images to be associated with the source revision and pipeline execution that produced them.

---

# Kubernetes Deployment

Shortnd runs on Amazon EKS using declarative Kubernetes resources.

## Kubernetes Resources

| Resource       | Responsibility                       |
| -------------- | ------------------------------------ |
| Namespace      | Application isolation                |
| Deployment     | Application lifecycle management     |
| Pods           | Application runtime                  |
| Service        | Stable internal application access   |
| Ingress        | External application traffic routing |
| ConfigMap      | Application configuration            |
| ServiceAccount | Workload identity                    |
| Migration Job  | Database migration execution         |
| RBAC           | Kubernetes authorization             |
| ResourceQuota  | Namespace resource governance        |
| LimitRange     | Container resource constraints       |

## Deployment Architecture

```mermaid
flowchart TD

    USER[Client] --> ALB[AWS Application Load Balancer]

    ALB --> ING[Ingress]

    ING --> SVC[Kubernetes Service]

    SVC --> POD1[Shortnd API Pod]
    SVC --> POD2[Shortnd API Pod]

    POD1 --> DB[(PostgreSQL)]
    POD2 --> DB

    JOB[Migration Job] --> DB
```

## Resource Management

Application resource requests and limits help Kubernetes make scheduling decisions and constrain container resource consumption.

Namespace-level resource governance is configured through:

- ResourceQuota.
- LimitRange.
- Container resource requests.
- Container resource limits.

These configurations help reduce resource contention and provide more predictable workload behavior.

## Database Migration Strategy

Database migrations are separated from the normal application request lifecycle through a Kubernetes Job definition.

This provides a mechanism for executing schema migrations as part of deployment operations.

## Health Monitoring

The application exposes a health endpoint used to evaluate application availability.

Health information also supports load balancer and operational verification.

---

# CI/CD Pipeline

Shortnd implements an end-to-end DevSecOps pipeline using GitHub Actions.

The pipeline integrates application quality checks, automated testing, dependency scanning, container security scanning, infrastructure validation, artifact publishing and Kubernetes deployment.

## Pipeline Stages

| Stage                     | Implementation             | Purpose                                 |
| ------------------------- | -------------------------- | --------------------------------------- |
| Linting                   | Python tooling             | Enforce code quality                    |
| Dependency scanning       | Dependency security checks | Identify vulnerable dependencies        |
| Automated testing         | Pytest and PostgreSQL 16   | Validate application behavior           |
| Container build           | Docker Buildx              | Build the application image             |
| Security scanning         | Trivy                      | Identify OS and library vulnerabilities |
| SBOM generation           | CycloneDX                  | Document software components            |
| Image publishing          | Amazon ECR                 | Store approved container images         |
| Infrastructure validation | Terraform                  | Validate infrastructure configuration   |
| Deployment                | Kubernetes and Amazon EKS  | Release the application                 |

## Pipeline Workflow

```mermaid
flowchart TD

    A[Git Push or Pull Request]

    A --> B[Lint]
    A --> C[Automated Tests]
    A --> D[Dependency Scan]
    A --> T[Terraform Validation]

    B --> E[Docker Build]
    C --> E
    D --> E

    E --> F[Trivy Security Scan]

    F --> G[CycloneDX SBOM Generation]

    G --> H[Publish Image to Amazon ECR]

    H --> I[Deploy to Amazon EKS]
    T --> I

    I --> J[Deployment Verification]
```

## CI/CD Job Responsibilities

| Job                  | Execution environment |
| -------------------- | --------------------- |
| Lint                 | GitHub-hosted runner  |
| Dependency scan      | GitHub-hosted runner  |
| Test                 | GitHub-hosted runner  |
| Build                | GitHub-hosted runner  |
| Security scan        | GitHub-hosted runner  |
| Publish image        | GitHub-hosted runner  |
| Terraform validation | GitHub-hosted runner  |
| Deploy               | Self-hosted runner    |

## Automated Testing Environment

The CI testing environment uses PostgreSQL 16 as a service container.

This allows application tests to run against a relational database during pipeline execution.

## Security Gates

The container security scan is configured to:

- Scan operating system vulnerabilities.
- Scan application library vulnerabilities.
- Generate a CycloneDX SBOM.
- Evaluate HIGH and CRITICAL severity findings.
- Fail the pipeline when applicable blocking vulnerabilities are detected.
- Exclude currently unfixed vulnerabilities from the blocking scan.

## Branch-Based Deployment Strategy

| Event                   | Behavior                          |
| ----------------------- | --------------------------------- |
| Feature/fix branch push | Run applicable CI checks          |
| Pull request            | Validate proposed changes         |
| Push to `dev`           | Run CI and publish approved image |
| Push to `main`          | Run CI, publish image and deploy  |

Image publishing is restricted to successful push events on `dev` and `main`.

Production deployment is restricted to successful pushes to `main`.

## Infrastructure Validation

Terraform validation includes:

- Recursive formatting checks.
- Terraform initialization without backend access.
- Infrastructure configuration validation.
- Independent networking module validation.

Deployment depends on both successful image publishing and successful infrastructure validation.

This allows infrastructure configuration failures to block deployment even when application checks pass.

---

# Self-Hosted Deployment Runner

## The Problem

GitHub-hosted runners execute outside the AWS VPC.

This creates a connectivity challenge when deployment operations require private network access to the Kubernetes API.

## The Solution

Shortnd introduces a dedicated self-hosted GitHub Actions runner provisioned through Terraform inside AWS.

The runner is responsible for executing the EKS deployment job.

It is separated from the general-purpose GitHub-hosted runners used for:

- Linting.
- Testing.
- Dependency scanning.
- Container building.
- Security scanning.
- Infrastructure validation.

## Runner Architecture

```mermaid
flowchart LR

    DEV[Developer] --> GH[GitHub Repository]

    GH --> ACTIONS[GitHub Actions]

    ACTIONS --> HOSTED[GitHub-hosted Runners]

    HOSTED --> CHECKS[CI and Security Checks]

    CHECKS --> ECR[Amazon ECR]

    ACTIONS --> RUNNER[Self-hosted EC2 Runner]

    RUNNER --> EKS[Amazon EKS]

    ECR --> EKS

    EKS --> APP[Shortnd Application]
```

## Runner Design

The deployment runner:

- Is provisioned through Terraform.
- Runs inside AWS.
- Provides private network connectivity for deployment operations.
- Uses GitHub Actions OIDC for AWS authentication.
- Is separated from general CI execution.
- Can be administered through AWS Systems Manager.

The workflow targets the runner using:

```yaml
runs-on: [self-hosted, linux, x64, shortnd-deployer]
```

## Deployment Concurrency

Production deployment jobs use a dedicated concurrency group.

```yaml
concurrency:
  group: shortnd-production-deployment
  cancel-in-progress: false
```

This prevents deployment jobs belonging to the same concurrency group from executing simultaneously.

## Engineering Benefits

- Better deployment network isolation.
- Controlled Kubernetes connectivity.
- Separation of build and deployment responsibilities.
- Infrastructure-managed runner provisioning.
- Reproducible deployment architecture.
- Reduced dependence on public deployment connectivity.

The self-hosted runner was introduced to address a real deployment connectivity challenge encountered during the project.

---

# Security Architecture

Security is integrated across the application, infrastructure and delivery lifecycle.

## Security Layers

| Layer              | Security mechanism              |
| ------------------ | ------------------------------- |
| Application        | Input validation                |
| Dependencies       | Dependency scanning             |
| Container          | Trivy vulnerability scanning    |
| Software inventory | CycloneDX SBOM                  |
| Infrastructure     | Terraform validation            |
| AWS identity       | IAM and OIDC                    |
| Kubernetes         | RBAC                            |
| Runtime            | Resource governance             |
| Configuration      | Environment-based configuration |
| Operations         | Metrics, logs and alerting      |

## GitHub Actions OIDC

Shortnd uses OpenID Connect to authenticate GitHub Actions with AWS.

Instead of relying on long-lived AWS access keys stored as repository secrets, GitHub Actions assumes a dedicated IAM role and receives temporary credentials.

## Authentication Flow

```mermaid
sequenceDiagram

    participant GH as GitHub Actions
    participant OIDC as GitHub OIDC
    participant STS as AWS STS
    participant IAM as AWS IAM
    participant AWS as AWS Resources

    GH->>OIDC: Request identity token
    OIDC-->>GH: Signed identity token

    GH->>STS: Assume role using token

    STS->>IAM: Evaluate trust and permissions

    IAM-->>STS: Authorization decision

    STS-->>GH: Temporary credentials

    GH->>AWS: Perform authorized operations
```

## Security Benefits

- No long-lived AWS access keys required in the CI/CD workflow.
- Temporary credentials.
- Dedicated IAM permissions.
- Improved auditability.
- Centralized cloud authorization.
- Reduced credential exposure.

## Kubernetes Authorization

AWS authentication and Kubernetes authorization are separate responsibilities.

An authenticated AWS identity does not automatically receive permission to manage Kubernetes resources.

Shortnd uses Kubernetes RBAC to control deployment identity access to application resources.

This separation supports the principle of least privilege.

## Container Vulnerability Management

Trivy is integrated into the CI/CD pipeline to identify vulnerabilities in:

- Operating system packages.
- Application libraries.

The scan is configured to evaluate HIGH and CRITICAL severity vulnerabilities.

The blocking scan excludes vulnerabilities for which fixes are currently unavailable.

This is an explicit vulnerability management decision rather than an assumption that all reported vulnerabilities have been resolved.

## Software Bill of Materials

A CycloneDX SBOM is generated during the security scanning stage.

The SBOM provides a structured inventory of software components included in the container image.

Benefits include:

- Improved dependency visibility.
- Vulnerability investigation.
- Software supply chain transparency.
- Artifact documentation.
- Security auditing support.

## Secrets and Configuration Management

The project separates application configuration from source code.

Example environment configuration files are version-controlled, while local environment files are excluded from version control.

Terraform state files and execution plans are also excluded.

Application secrets access is supported through dedicated AWS IAM infrastructure configuration.

## Security Philosophy

The objective is not to assume that a single security scan makes an application secure.

Instead, Shortnd demonstrates a layered approach involving:

- Prevention.
- Automated detection.
- Controlled authentication.
- Authorization.
- Vulnerability visibility.
- Operational monitoring.
- Continuous improvement.

---

# Testing Strategy

Testing is integrated into the application development and delivery lifecycle.

## Testing Objectives

- Validate expected application behavior.
- Detect regressions.
- Validate request handling.
- Verify URL creation and redirection behavior.
- Validate database interactions.
- Prevent defective application changes from progressing through the pipeline.

## Testing Layers

| Testing layer           | Purpose                                        |
| ----------------------- | ---------------------------------------------- |
| Application tests       | Validate application behavior                  |
| Database-backed tests   | Validate persistence and database interactions |
| Input validation tests  | Validate request handling                      |
| Linting                 | Enforce code quality                           |
| Dependency scanning     | Identify dependency security risks             |
| Container scanning      | Identify image vulnerabilities                 |
| Deployment verification | Validate application rollout                   |

## Automated Testing

Application tests are maintained in:

```text
api/tests/
```

The CI pipeline provisions PostgreSQL 16 during testing and executes the application test suite.

## Test Database Isolation

The pipeline uses a dedicated test database:

```text
shortnd_test
```

This separates test data from application production data.

## Why Testing Matters

Automated testing allows application changes to be evaluated consistently before container publishing and deployment.

Testing is treated as a continuous engineering activity rather than a final manual step.

---

# Observability

Shortnd implements observability to provide visibility into application behavior, infrastructure health and operational failures.

The observability architecture combines:

- Metrics.
- Dashboards.
- Alerting.
- Centralized logging.
- Log investigation.

## Observability Architecture

```mermaid
flowchart TD

    API[Shortnd API] --> METRICS[Application Metrics]

    EKS[Kubernetes Cluster] --> METRICS

    METRICS --> PROM[Prometheus]

    PROM --> GRAFANA[Grafana]

    PROM --> AM[Alertmanager]

    EKS --> ALLOY[Grafana Alloy]

    ALLOY --> LOKI[Loki]

    LOKI --> GRAFANA
```

---

## Metrics Monitoring

Prometheus collects application and infrastructure metrics.

Monitoring is configured through the Kubernetes monitoring resources and the kube-prometheus-stack.

### Application Metrics

Application monitoring provides visibility into HTTP behavior, including:

- Request volume.
- Request latency.
- HTTP response behavior.
- Application availability.
- Error trends.

### Kubernetes Metrics

Kubernetes monitoring provides visibility into:

- Pod availability.
- Deployment state.
- Container resource consumption.
- Node resource consumption.
- Workload scheduling.
- Cluster resource behavior.

## Monitoring Configuration

Monitoring resources are maintained in:

```text
k8s/monitoring/
```

Key configuration files include:

| File                          | Purpose                        |
| ----------------------------- | ------------------------------ |
| `monitoring-values.yaml`      | Monitoring stack configuration |
| `shortnd-servicemonitor.yaml` | Application metrics discovery  |
| `shortnd-alerts.yml`          | Application alert definitions  |

The repository also contains a local kube-prometheus-stack Helm chart directory.

---

## ServiceMonitor

A ServiceMonitor provides Prometheus Operator with configuration for discovering and scraping application metrics.

This allows application monitoring to be integrated into the Kubernetes observability stack through declarative configuration.

---

## Grafana Dashboards

Grafana provides visualization and operational investigation capabilities.

Dashboards support investigation of:

- HTTP request trends.
- Application latency.
- Error behavior.
- Pod availability.
- Container resource consumption.
- Infrastructure performance.
- Application logs.

Dashboards provide a central interface for understanding application behavior over time.

---

## Alerting

Prometheus alerting rules are used to identify abnormal application behavior.

Alertmanager handles alert routing.

### Application Alert Categories

| Alert                    | Purpose                                    |
| ------------------------ | ------------------------------------------ |
| Elevated HTTP error rate | Detect abnormal application failures       |
| Elevated request latency | Detect application performance degradation |

Alerting allows operational issues to be identified without relying exclusively on manual dashboard inspection.

---

## Centralized Logging

Application logs are collected through Grafana Alloy and stored in Loki.

### Logging Flow

```mermaid
flowchart LR

    POD1[API Pod] --> ALLOY[Grafana Alloy]

    POD2[API Pod] --> ALLOY

    ALLOY --> LOKI[Loki]

    LOKI --> GRAFANA[Grafana]

    GRAFANA --> USER[Operator]
```

### Logging Components

| Component     | Responsibility                 |
| ------------- | ------------------------------ |
| Application   | Generates runtime logs         |
| Kubernetes    | Hosts application workloads    |
| Grafana Alloy | Collects and forwards logs     |
| Loki          | Stores and indexes log streams |
| Grafana       | Queries and visualizes logs    |

### Logging Benefits

- Centralized application investigation.
- Visibility across multiple replicas.
- Reduced dependence on individual pod log access.
- Historical log analysis.
- Correlation of application failures with metrics.
- Faster troubleshooting.

## Logging Configuration

```text
k8s/monitoring/alloy/
k8s/monitoring/loki/
```

## Metrics and Logs

Metrics help answer:

> What is happening?

Logs help answer:

> Why is it happening?

Combining both provides a more complete operational view of the platform.

---

# Deployment Rollback

A deployment strategy should include a recovery mechanism when an application release introduces unexpected behavior.

Shortnd includes operational validation of Kubernetes deployment rollback.

## Rollback Objectives

- Recover from defective application releases.
- Restore a previously deployed application revision.
- Minimize operational disruption.
- Verify workload availability after recovery.
- Confirm that the restored application continues to serve requests.

## Rollback Process

```mermaid
flowchart TD

    A[Deploy New Version] --> B[Verify Rollout]

    B --> C{Deployment Healthy?}

    C -->|Yes| D[Continue Operations]

    C -->|No| E[Identify Previous Revision]

    E --> F[Initiate Rollback]

    F --> G[Verify Rollback Status]

    G --> H[Verify Pod Readiness]

    H --> I[Validate Application Endpoint]
```

## Inspect Deployment History

```bash
kubectl rollout history deployment/shortnd-api \
  -n shortnd
```

## Roll Back Deployment

```bash
kubectl rollout undo deployment/shortnd-api \
  -n shortnd
```

## Roll Back to a Specific Revision

```bash
kubectl rollout undo deployment/shortnd-api \
  -n shortnd \
  --to-revision=<revision-number>
```

## Verify Rollback

```bash
kubectl rollout status deployment/shortnd-api \
  -n shortnd
```

```bash
kubectl get pods -n shortnd
```

## Rollback Validation

Rollback testing included verification of:

- Previous container image availability.
- Deployment revision history.
- Restored container image.
- Pod readiness.
- Application endpoint behavior.

## Rollback Limitations

Application rollback does not automatically reverse database schema migrations.

Database compatibility must therefore be considered when introducing schema changes.

Rollback should be treated as a controlled operational recovery mechanism rather than a substitute for automated testing.

---

# Engineering Challenges and Solutions

A major objective of Shortnd is to document not only what was implemented, but also why specific engineering decisions were made.

## 1. Private Kubernetes Deployment Connectivity

### Challenge

GitHub-hosted runners execute outside the AWS VPC, creating connectivity challenges when deploying to Kubernetes through private network paths.

### Solution

Provision a self-hosted GitHub Actions runner inside AWS using Terraform.

### Learning Outcome

Deployment automation must account for network architecture, identity, authorization and operational access.

---

## 2. AWS Authentication from CI/CD

### Challenge

Automated deployment requires AWS permissions without exposing long-lived credentials.

### Solution

Use GitHub Actions OIDC to assume dedicated AWS IAM roles.

### Learning Outcome

Federated authentication provides a more secure alternative to static cloud credentials.

---

## 3. Kubernetes Authorization

### Challenge

Successful AWS authentication does not automatically provide Kubernetes resource permissions.

### Solution

Configure Kubernetes RBAC for the deployment identity.

### Learning Outcome

Authentication and authorization are distinct layers of platform security.

---

## 4. Container Vulnerability Management

### Challenge

Application dependencies and operating system packages may introduce known vulnerabilities into container images.

### Solution

Integrate dependency scanning, Trivy image scanning and SBOM generation into CI/CD.

### Learning Outcome

Vulnerability management requires continuous evaluation, remediation and explicit handling of findings without available fixes.

---

## 5. Kubernetes Resource Constraints

### Challenge

Insufficient cluster capacity can prevent workloads from being scheduled.

### Solution

Evaluate worker node capacity, workload resource requirements and cluster scaling needs.

### Learning Outcome

Cluster capacity planning must account for both application workloads and supporting platform services.

---

## 6. Application Observability

### Challenge

A healthy Kubernetes deployment does not necessarily mean that the application is performing correctly.

### Solution

Integrate Prometheus, Grafana, ServiceMonitor resources and application alerting.

### Learning Outcome

Infrastructure availability and application behavior must both be monitored.

---

## 7. Centralized Logging

### Challenge

Investigating application logs directly from individual pods becomes less convenient as replicas increase.

### Solution

Collect logs through Grafana Alloy and store them centrally in Loki.

### Learning Outcome

Centralized logging improves operational visibility across distributed workloads.

---

## 8. Deployment Recovery

### Challenge

A successful deployment operation does not guarantee that the released application behaves as expected.

### Solution

Validate deployment history, rollback procedures, pod readiness and application behavior after recovery.

### Learning Outcome

Deployment engineering must include recovery procedures, not only release automation.

---

# Local Development

Docker Compose provides a local environment consisting of two services:

- `api`
- `postgres`

## Prerequisites

- Docker.
- Docker Compose.
- Git.

## 1. Clone the Repository

```bash
git clone https://github.com/elkumah/shortnd.git
```

```bash
cd shortnd
```

## 2. Configure Environment Variables

Create a local environment file from the provided example.

```bash
cp .env.example .env
```

Update the values in `.env` as required for your local environment.

## Environment Variables

| Variable            | Purpose                          |
| ------------------- | -------------------------------- |
| `POSTGRES_HOST`     | PostgreSQL hostname              |
| `POSTGRES_PORT`     | PostgreSQL port                  |
| `POSTGRES_USER`     | Database username                |
| `POSTGRES_PASSWORD` | Database password                |
| `POSTGRES_DB`       | Database name                    |
| `BASE_URL`          | Base URL used by the application |

Do not commit your local `.env` file.

## 3. Start the Application

```bash
docker compose up --build
```

To run the containers in detached mode:

```bash
docker compose up -d --build
```

## 4. Verify Services

```bash
docker compose ps
```

Expected services:

```text
postgres
api
```

## 5. View Application Logs

```bash
docker compose logs -f api
```

## 6. View Database Logs

```bash
docker compose logs -f postgres
```

## 7. Stop the Environment

```bash
docker compose down
```

---

# Running Automated Tests

The application test suite is maintained in the `api/tests/` directory.

## Prerequisites

- Python.
- Application dependencies.
- A configured test database.

## Install Dependencies

```bash
cd api
```

```bash
python -m pip install -r requirements.txt
```

## Execute Tests

```bash
python -m pytest
```

Ensure the test database configuration points to a dedicated test database before running the suite.

## Database Migrations

Alembic manages database schema changes.

From the `api/` directory:

```bash
alembic upgrade head
```

Migration execution requires a correctly configured database connection.

---

# Operational Verification

## Kubernetes Workloads

```bash
kubectl get pods -n shortnd
```

## Deployment Status

```bash
kubectl get deployment -n shortnd
```

## Services

```bash
kubectl get services -n shortnd
```

## Ingress

```bash
kubectl get ingress -n shortnd
```

## Application Logs

```bash
kubectl logs deployment/shortnd-api \
  -n shortnd \
  --tail=50
```

## Follow Application Logs

```bash
kubectl logs -f deployment/shortnd-api \
  -n shortnd
```

## Deployment History

```bash
kubectl rollout history deployment/shortnd-api \
  -n shortnd
```

## Deployment Rollout Status

```bash
kubectl rollout status deployment/shortnd-api \
  -n shortnd
```

## Application Health

Using the configured application endpoint:

```bash
curl -i <BASE_URL>/health
```

## Monitoring Resources

```bash
kubectl get pods -n monitoring
```

```bash
kubectl get servicemonitor -n monitoring
```

```bash
kubectl get prometheusrules -n monitoring
```

These commands support operational investigation of the application and monitoring stack.

---

# DevSecOps Lifecycle

Shortnd integrates security and operational practices across the software delivery lifecycle.

```mermaid
flowchart LR

    PLAN[Plan] --> CODE[Code]

    CODE --> BUILD[Build]

    BUILD --> TEST[Test]

    TEST --> SECURE[Secure]

    SECURE --> RELEASE[Release]

    RELEASE --> DEPLOY[Deploy]

    DEPLOY --> OPERATE[Operate]

    OPERATE --> MONITOR[Monitor]

    MONITOR --> FEEDBACK[Feedback]

    FEEDBACK --> PLAN
```

## Lifecycle Responsibilities

| Stage   | Implementation                             |
| ------- | ------------------------------------------ |
| Plan    | Architecture and infrastructure design     |
| Code    | Application and infrastructure development |
| Build   | Docker                                     |
| Test    | Pytest and PostgreSQL                      |
| Secure  | Dependency scanning, Trivy and SBOM        |
| Release | Versioned container artifacts              |
| Deploy  | GitHub Actions and EKS                     |
| Operate | Kubernetes workload management             |
| Monitor | Prometheus, Grafana, Loki and Alertmanager |
| Recover | Deployment rollback                        |
| Improve | Investigation and iterative engineering    |

---

# Future Improvements

Shortnd provides a foundation for additional production-hardening and platform engineering capabilities.

Potential improvements include:

## Security

- Additional static application security testing.
- Infrastructure security scanning.
- Automated secret scanning.
- Continuous vulnerability remediation.
- Container image signing.
- Artifact provenance and verification.
- Additional Kubernetes policy enforcement.

## Reliability

- High-availability testing.
- Failure injection.
- Database recovery testing.
- Backup and restoration validation.
- Disaster recovery planning.
- Capacity and load testing.
- Automated rollback strategies.

## Observability

- Distributed tracing.
- Service-level indicators.
- Service-level objectives.
- Error budget monitoring.
- Additional application-specific dashboards.
- Alert noise reduction.

## Platform Engineering

- Reusable Terraform modules.
- Environment-specific infrastructure.
- GitOps-based deployment.
- Automated environment provisioning.
- Internal developer platform capabilities.
- Policy as Code.

## Cost Optimization

- Infrastructure utilization analysis.
- Container image retention optimization.
- Storage lifecycle management.
- Resource rightsizing.
- Monitoring data retention optimization.

These improvements represent opportunities for continued learning and platform maturity rather than a claim that they are currently implemented.

---

# Key Engineering Lessons

Shortnd demonstrates several important engineering principles.

## Infrastructure and Application Engineering Are Connected

Application behavior is influenced by infrastructure, networking, identity, storage and runtime configuration.

## Security Should Be Integrated Early

Security checks are more effective when integrated into automated delivery workflows rather than postponed until deployment.

## Authentication Is Not Authorization

Establishing identity does not automatically grant permission to perform an operation.

## Deployment Is Not the End of Engineering

A deployed application must still be monitored, investigated, maintained and recovered when failures occur.

## Observability Supports Reliability

Metrics, logs and alerts provide the evidence required to understand operational behavior and make informed decisions.

## Recovery Must Be Considered During Design

Reliable systems require recovery mechanisms and validated operational procedures.

## Engineering Decisions Should Be Explainable

Tools alone do not demonstrate engineering capability. The ability to explain why a solution was chosen, what problem it solves and what trade-offs it introduces is equally important.

---

# Project Status

**Core platform implementation completed as a DevSecOps portfolio milestone.**

Shortnd demonstrates the design, provisioning, security, deployment, monitoring and operational management of a cloud-native application on AWS.

The project is intended as a practical engineering portfolio and learning platform.

It demonstrates production-oriented engineering practices but has not been presented as a formally certified or fully production-ready system.

Additional production-hardening opportunities remain, including further security review, operational resilience improvements, disaster recovery planning and cost optimization.

---

# Author

**Emmanuel Fordjour Kumah**

DevOps, DevSecOps, Platform Engineering and Site Reliability Engineering.

Building practical cloud-native projects while documenting engineering decisions, challenges and lessons.

## Connect With Me

- LinkedIn: [Emmanuel Fordjour Kumah](https://www.linkedin.com/in/emmanuel-fordjour/)
- YouTube: [DevOpsWithEmma](https://www.youtube.com/@DevOpsWithEmma)

---

# Final Note

Shortnd was built as more than an application deployment exercise.

It represents an engineering journey through application development, cloud infrastructure, automation, security, networking, Kubernetes, observability and operational recovery.

The project's objective is to demonstrate the ability to reason about systems, identify engineering problems, evaluate solutions, implement improvements and operate cloud-native workloads using practical DevOps, DevSecOps, Platform Engineering and Site Reliability Engineering principles.
