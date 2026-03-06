# DevOps Intern Final Assessment

**Name:** Dhananjay Kalyankar  
**Date:** March 6, 2026  
**Project:** Complete DevOps Workflow Implementation

![CI/CD Status](https://github.com/Dhananjay7757/devops-intern-final/actions/workflows/ci.yml/badge.svg)

## 📋 Project Overview

This repository demonstrates a complete DevOps workflow using industry-standard open-source tools:
- **Git/GitHub** for version control
- **Linux** scripting for system automation
- **Docker** for containerization
- **GitHub Actions** for CI/CD pipelines
- **Nomad** for job orchestration
- **Grafana Loki** for log aggregation and monitoring

---

## 🚀 Project Steps

### 1. Git & GitHub Setup ✅

Repository initialized with:
- README.md (this file)
- Sample Python script
- Proper project structure

**To clone this repo:**
```bash
git clone https://github.com/Dhananjay7757/devops-intern-final.git
cd devops-intern-final
```

---

### 2. Linux & Scripting Basics ✅

Created a system information script that displays:
- Current user
- Current date/time
- Disk usage statistics

**To run the script:**
```bash
cd scripts
chmod +x sysinfo.sh
./sysinfo.sh
```

**On Windows (PowerShell):**
```powershell
bash scripts/sysinfo.sh
```

---

### 3. Docker Basics ✅

Containerized the Python application using Docker.

**Build the Docker image:**
```bash
docker build -t hello-devops .
```

**Run the container:**
```bash
docker run --rm hello-devops
```

**Expected output:**
```
Hello, DevOps!
```

**View running containers:**
```bash
docker ps
```

**Stop the container:**
```bash
docker stop <container-id>
```

---

### 4. CI/CD with GitHub Actions ✅

Automated pipeline that:
- Triggers on every push to the repository
- Runs the Python script automatically
- Validates the workflow

**Workflow location:** `.github/workflows/ci.yml`

**To view workflow runs:**
1. Go to your repository on GitHub
2. Click on "Actions" tab
3. View the CI pipeline status

The status badge at the top of this README shows the current build status.

---

### 5. Job Deployment with Nomad ✅

Created a Nomad job definition for container orchestration.

**Prerequisites:**
- Install Nomad: https://www.nomadproject.io/downloads

**Start Nomad in dev mode (for testing):**
```bash
nomad agent -dev
```

**Run the Nomad job:**
```bash
nomad job run nomad/hello.nomad
```

**Check job status:**
```bash
nomad status hello-devops
```

**View job logs:**
```bash
nomad alloc logs <allocation-id>
```

**Stop the job:**
```bash
nomad job stop hello-devops
```

---

### 6. Monitoring with Grafana Loki ✅

Set up log aggregation using Loki.

**Quick setup using Docker:**
```bash
# Start Loki
docker run -d --name=loki -p 3100:3100 grafana/loki:latest

# Start Grafana
docker run -d --name=grafana -p 3000:3000 grafana/grafana:latest
```

**Configuration details:** See `monitoring/loki_setup.txt`

**Access Grafana:**
- URL: http://localhost:3000
- Default credentials: admin/admin

**Query logs:**
```bash
# Using LogCLI
logcli query '{job="hello-devops"}'
```

---

## 📁 Repository Structure

```
devops-intern-final/
├── README.md                      # This file
├── hello.py                       # Sample Python application
├── Dockerfile                     # Container definition
├── .github/
│   └── workflows/
│       └── ci.yml                 # GitHub Actions CI/CD pipeline
├── scripts/
│   └── sysinfo.sh                 # Linux system information script
├── nomad/
│   └── hello.nomad                # Nomad job definition
└── monitoring/
    └── loki_setup.txt             # Loki configuration notes
```

---

## 🧪 Testing the Complete Pipeline

### Step-by-step verification:

1. **Test Python script locally:**
   ```bash
   python hello.py
   ```

2. **Test Linux script:**
   ```bash
   bash scripts/sysinfo.sh
   ```

3. **Test Docker container:**
   ```bash
   docker build -t hello-devops .
   docker run --rm hello-devops
   ```

4. **Push to GitHub and verify CI/CD:**
   ```bash
   git add .
   git commit -m "Complete DevOps pipeline"
   git push origin main
   ```
   Then check the Actions tab on GitHub.

5. **Test Nomad deployment (requires Nomad installed):**
   ```bash
   nomad agent -dev &
   nomad job run nomad/hello.nomad
   nomad status hello-devops
   ```

6. **Verify monitoring:**
   ```bash
   docker run -d -p 3100:3100 grafana/loki:latest
   curl http://localhost:3100/ready
   ```

---

## 🛠️ Tools & Technologies Used

| Tool | Purpose | Version |
|------|---------|---------|
| Git | Version control | 2.x |
| GitHub | Remote repository & CI/CD | - |
| Python | Application runtime | 3.x |
| Docker | Containerization | 20.x+ |
| GitHub Actions | CI/CD automation | - |
| Nomad | Job orchestration | 1.x |
| Grafana Loki | Log aggregation | Latest |

---

## 📚 Learning Outcomes

- ✅ Version control with Git/GitHub
- ✅ Linux shell scripting
- ✅ Container creation with Docker
- ✅ CI/CD pipeline automation
- ✅ Container orchestration with Nomad
- ✅ Log monitoring and aggregation
- ✅ DevOps documentation best practices

---

## 🔗 Useful Resources

- [Git Documentation](https://git-scm.com/doc)
- [Docker Documentation](https://docs.docker.com/)
- [GitHub Actions Documentation](https://docs.github.com/actions)
- [Nomad Documentation](https://www.nomadproject.io/docs)
- [Grafana Loki Documentation](https://grafana.com/docs/loki/)

---

## 📝 Notes

This project demonstrates a production-like DevOps workflow in a development environment. For production deployments, additional considerations include:
- Security hardening
- Resource optimization
- High availability configuration
- Proper secret management
- Network security

---

## ✨ Extra Credit (Optional)

Future enhancements could include:
- MLFlow integration for experiment tracking
- Virtual machine deployment
- Kubernetes migration
- Terraform infrastructure as code
- Prometheus metrics collection

---

**Repository:** https://github.com/Dhananjay7757/devops-intern-final  
**Author:** Dhananjay Kalyankar  
**License:** MIT
