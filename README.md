# Cow Wisdom Web Server

## Prerequisites

```bash
sudo apt install fortune-mod cowsay -y
```

## How to Use

1. Run `./wisecow.sh`
2. The application runs on port `4499`.
3. Open `http://localhost:4499` in your browser when the server is running.

---

# Problem Statement 1: Deploy Wisecow on Kubernetes

## Objective

Deploy the Wisecow application as a Kubernetes application.

## Requirements

1. Create a Dockerfile and Kubernetes manifests to deploy the application.
2. Expose the Wisecow application using a Kubernetes Service.
3. Create a GitHub Actions workflow to build and push a new Docker image when changes are made.
4. Enable secure TLS communication for the Wisecow application.

## Expected Artifacts

1. GitHub repository containing the application, Dockerfile, Kubernetes manifests, and required artifacts.
2. GitHub Actions workflow.
3. Private GitHub repository with access enabled for GitHub ID `nyrahul`.

## Docker

The application was containerized using Docker.

Docker image:

```text
riyaya01/wisecow:1.0
```

## Kubernetes

Kubernetes manifests are located in:

```text
k8s/
```

The manifests include:

- `deployment.yaml`
- `service.yaml`
- `ingress.yaml`

## TLS

TLS was configured using a Kubernetes TLS secret:

```bash
kubectl create secret tls wisecow-tls --key wisecow.key --cert wisecow.crt
```

The Ingress was applied using:

```bash
kubectl apply -f k8s/ingress.yaml
```

The application was successfully tested using:

```bash
curl -k --resolve wisecow.local:8443:127.0.0.1 https://wisecow.local:8443/
```

## GitHub Actions

The GitHub Actions workflow is located at:

```text
.github/workflows/ci-cd.yml
```

The workflow automates the Docker image build and push process.

---

# Problem Statement 2: Linux Monitoring and Application Health Checks

Two objectives were selected and implemented using Bash.

## Objective 1: System Health Monitoring

### Script

```text
scripts/system_health.sh
```

The script checks:

- CPU usage
- Memory usage
- Disk usage
- Number of running processes

### Thresholds

| Metric | Threshold |
|---|---:|
| CPU | 80% |
| Memory | 80% |
| Disk | 80% |

If a threshold is exceeded, the script displays an alert.

### How to Run

```bash
chmod +x scripts/system_health.sh
./scripts/system_health.sh
```

### Test Result

The script was successfully tested inside an Ubuntu 22.04 Linux container.

Example:

```text
SYSTEM HEALTH MONITOR

CPU Usage: 2%
CPU usage is within normal limits.

Memory Usage: 31%
Memory usage is within normal limits.

Disk Usage: 2%
Disk usage is within normal limits.

Running Processes: 5
```

---

## Objective 4: Application Health Checker

### Script

```text
scripts/app_health.sh
```

The script checks whether an application is available by checking its HTTP status code.

It:

- Accepts a URL as an argument
- Sends an HTTP request
- Checks the HTTP status code
- Reports the application as UP or DOWN

### UP Test

```bash
./scripts/app_health.sh https://example.com
```

Result:

```text
STATUS: UP
HTTP Status Code: 200
```

### DOWN Test

```bash
./scripts/app_health.sh http://localhost:9999
```

Result:

```text
STATUS: DOWN
HTTP Status Code: 000
```

The script successfully detected both UP and DOWN states.

---

# Testing Summary

| Objective | Script | Status |
|---|---|---|
| System Health Monitoring | `scripts/system_health.sh` | Completed |
| Application Health Checker | `scripts/app_health.sh` | Completed |

## Technologies Used

- Bash
- Linux
- Ubuntu 22.04
- Docker
- Kubernetes
- Kind
- NGINX Ingress
- Git
- GitHub
- GitHub Actions
- Docker Hub
- curl
