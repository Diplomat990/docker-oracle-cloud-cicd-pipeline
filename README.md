# CI/CD Docker Oracle Cloud Monitoring Pipeline

## Project Overview

This project demonstrates a real-world CI/CD deployment pipeline using GitHub Actions, Docker, Oracle Cloud Linux, Prometheus, Node Exporter and Grafana.

The goal is to automatically build, test and deploy a custom Nginx Docker application to an Oracle Cloud VM, then monitor the server and application.

## Problem

A company needs a simple automated deployment process where developers push code to GitHub and the application is automatically tested, deployed and monitored on a Linux cloud server.

## Architecture

```text
Developer
   |
   | git push
   v
GitHub Repository
   |
   | GitHub Actions CI/CD
   v
Oracle Cloud VM - oci-web01
   |
   | Docker Compose
   v
Custom Nginx Web App

Monitoring:
Prometheus + Node Exporter + Grafana
```

## Tools Used

- GitHub
- GitHub Actions
- Docker
- Docker Compose
- Nginx
- Oracle Cloud Infrastructure
- Oracle Linux
- SSH
- Prometheus
- Node Exporter
- Grafana
- Bash scripting

## CI/CD Flow

```text
Git push
   ↓
GitHub Actions starts
   ↓
HTML file test
   ↓
Docker image build test
   ↓
Container test
   ↓
SSH to Oracle Cloud VM
   ↓
Copy project files
   ↓
Restart Docker container
   ↓
Run health check
   ↓
Deployment complete
```

## Oracle VM Setup

| Item | Value |
|---|---|
| VM Name | oci-web01 |
| OS | Oracle Linux |
| SSH User | opc |
| Public IP | YOUR_OCI_PUBLIC_IP |
| Application Port | 80 |
| Monitoring Ports | 9100, 3000 |

Required firewall/security rules:

| Port | Purpose |
|---|---|
| 22 | SSH |
| 80 | Web application |
| 443 | HTTPS future use |
| 9100 | Node Exporter |
| 3000 | Grafana |

## GitHub Secrets

The following secrets are required in GitHub Actions:

| Secret | Purpose |
|---|---|
| `OCI_HOST` | Oracle VM public IP address |
| `OCI_USER` | SSH user, usually `opc` |
| `OCI_SSH_KEY` | Private SSH key used to connect to the VM |

Secrets are stored in:

```text
GitHub Repo → Settings → Secrets and variables → Actions
```

## Deployment Steps

### 1. Create project files

The project contains:

```text
app/
nginx/
scripts/
monitoring/
.github/workflows/
Dockerfile
compose.yml
README.md
```

### 2. Push to GitHub

```bash
git add .
git commit -m "Initial CI/CD Docker Oracle Cloud pipeline"
git push
```

### 3. GitHub Actions runs automatically

The pipeline:

- Checks out the code
- Tests the HTML file
- Builds the Docker image
- Runs a test container
- Connects to Oracle Cloud using SSH
- Copies the project to the VM
- Deploys using Docker Compose
- Runs a public health check

### 4. Validate deployment

```bash
ssh opc@YOUR_OCI_PUBLIC_IP
docker ps
curl http://localhost
```

Browser test:

```text
http://YOUR_OCI_PUBLIC_IP
```

## Monitoring

Monitoring is added using Prometheus, Node Exporter and Grafana.

Prometheus config:

```yaml
global:
  scrape_interval: 15s

scrape_configs:
  - job_name: "oci-web01"
    static_configs:
      - targets: ["node_exporter:9100"]
```

Monitoring purpose:

- Prove the server is running
- Check CPU and memory
- Check disk usage
- Confirm Node Exporter is reachable
- Provide Grafana dashboard evidence

## Evidence Screenshots

Store screenshots in:

```text
screenshots/
```

Recommended screenshots:

- GitHub Actions successful run
- Oracle Cloud VM running
- SSH connection to `oci-web01`
- Docker containers running
- Website live in browser
- Node Exporter metrics page
- Prometheus targets page
- Grafana dashboard

## Runbook

### Check container status

```bash
docker ps
```

### Restart application

```bash
cd /opt/cicd-monitoring-cloud-pipeline
docker compose -f compose.yml down
docker compose -f compose.yml up -d --build
```

### Check website locally

```bash
curl http://localhost
```

### Check website publicly

```bash
curl http://YOUR_OCI_PUBLIC_IP
```

### Check logs

```bash
docker logs cloud_nginx_app
```

### Check Node Exporter

```bash
curl http://localhost:9100/metrics
```

## Lessons Learned

- CI/CD reduces manual deployment effort.
- GitHub Actions can securely deploy to a Linux VM using SSH secrets.
- Docker Compose makes application deployment repeatable.
- Health checks prove the deployment worked.
- Monitoring is important because deployment alone does not prove long-term availability.
- Screenshots and reports make the project useful as portfolio evidence.

## Skills Demonstrated

- Git and GitHub workflow
- GitHub Actions CI/CD
- Docker image build and test
- Docker Compose deployment
- Oracle Cloud Linux VM administration
- SSH-based deployment
- Linux firewall awareness
- Prometheus and Grafana monitoring
- Troubleshooting and documentation

## Resume Bullet

Built a CI/CD pipeline that builds, tests and deploys a custom Dockerised Nginx application to an Oracle Cloud Linux VM using GitHub Actions, SSH deployment, Docker Compose, Prometheus, Node Exporter, Grafana monitoring and automated health checks.

## Project Status

| Task | Status |
|---|---|
| Oracle VM created | In progress |
| Docker app created | In progress |
| GitHub Actions workflow | In progress |
| Cloud deployment | In progress |
| Monitoring | Planned |
| Grafana dashboard | Planned |
| Screenshots | Planned |
