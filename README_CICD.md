# CI/CD Pipeline Setup Guide

This guide explains how to set up and run the complete CI/CD pipeline with **GitHub Actions** and **Jenkins**.

---

## Prerequisites

1. **Docker Hub Account** – Create one at https://hub.docker.com/
2. **GitHub Repository** – Push this project to GitHub
3. **Jenkins Server** (optional) – For Jenkins pipeline
4. **Git** – Already on your machine

---

## Step 1: Push Initial Image to Docker Hub

### 1.1 Log in to Docker Hub locally
```powershell
docker login
# Enter your Docker Hub username and password/PAT
```

### 1.2 Tag and push the image
Replace `YOUR_DOCKERHUB_USERNAME` with your Docker Hub username:

```powershell
docker tag testautomationlive:latest YOUR_DOCKERHUB_USERNAME/testautomationlive:latest
docker push YOUR_DOCKERHUB_USERNAME/testautomationlive:latest
```

---

## Step 2: GitHub Actions Setup

### 2.1 Push code to GitHub
```powershell
git init
git add .
git commit -m "Initial commit with CI/CD setup"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/TestAutomationLive1.git
git push -u origin main
```

### 2.2 Add GitHub Secrets
1. Go to your GitHub repository
2. Navigate to **Settings** → **Secrets and variables** → **Actions**
3. Add the following secrets:
   - `DOCKER_USERNAME`: Your Docker Hub username
   - `DOCKER_PASSWORD`: Your Docker Hub password or Personal Access Token

### 2.3 Trigger GitHub Actions
The workflow `.github/workflows/ci.yml` will automatically run on:
- Every push to `main` or `develop` branches
- Every pull request to `main`

The workflow:
1. Checks out the code
2. Builds the Docker image
3. Runs the tests
4. Pushes to Docker Hub (only on main branch push)

---

## Step 3: Jenkins Setup (Optional)

### 3.1 Prerequisites
- Jenkins server running
- Jenkins plugins: `Docker`, `GitHub`, `Pipeline`

### 3.2 Jenkins Configuration

#### Option A: Using Declarative Pipeline (Recommended)
1. Create a new **Pipeline** job in Jenkins
2. Under **Pipeline** section:
   - Select **Pipeline script from SCM**
   - Choose **Git**
   - Repository URL: `https://github.com/YOUR_USERNAME/TestAutomationLive1.git`
   - Credentials: (add GitHub credentials if private repo)
   - Script Path: `Jenkinsfile`
3. Save and run

#### Option B: Manual Jenkinsfile Configuration
1. Create a new **Pipeline** job
2. Paste the content from `Jenkinsfile` into the **Pipeline** script section
3. Save

### 3.3 Add Jenkins Credentials
1. Go to **Jenkins Dashboard** → **Manage Jenkins** → **Manage Credentials** → **System**
2. Click **Global credentials**
3. Add credentials:
   - **Kind**: Username with password
   - **Scope**: Global
   - **Username**: Your Docker Hub username
   - **Password**: Your Docker Hub password or PAT
   - **ID**: `docker-hub-credentials`
4. Save

### 3.4 Configure Webhooks (Auto-trigger on Push)
1. Go to your GitHub repository → **Settings** → **Webhooks**
2. Click **Add webhook**
3. Payload URL: `http://YOUR_JENKINS_URL:8080/github-webhook/`
4. Content type: `application/json`
5. Event trigger: `Push events` and `Pull request events`
6. Save

---

## Step 4: Verify the Pipeline

### GitHub Actions
- Go to your repository → **Actions** tab
- Watch the workflow run
- Verify the image is pushed to Docker Hub

### Jenkins
- Check the Jenkins job build logs
- Verify the Docker image was built and pushed

### Docker Hub
- Log in to https://hub.docker.com/
- Navigate to your repository
- Confirm the new image tags are present

---

## CI/CD Workflow Overview

```
Code Push to GitHub
        ↓
   [GitHub Actions OR Jenkins]
        ↓
   Checkout Code
        ↓
   Build Docker Image
        ↓
   Run Tests in Container
        ↓
   If tests pass & on main branch
        ↓
   Push Image to Docker Hub
        ↓
   [Success] Image available for deployment
```

---

## Running Tests Locally (Manual)

To test the pipeline locally without CI/CD:

```powershell
# Build image
docker build -t testautomationlive .

# Run tests
docker run --rm testautomationlive

# For verbose output
docker run --rm testautomationlive mvn clean test
```

---

## Troubleshooting

### Docker Login Failed
- Verify Docker Hub credentials are correct
- If using 2FA, use a Personal Access Token instead of password
- Check Docker is logged in: `docker info | grep Username`

### Image Not Found on Docker Hub
- Verify the image was pushed successfully: `docker push logs`
- Check repository is public or you have access
- Verify username in workflow/Jenkinsfile matches

### Tests Failing in Container
- Run the container locally to reproduce: `docker run --rm testautomationlive`
- Check logs for compilation or runtime errors
- Ensure `pom.xml` has all required dependencies

### Jenkins Not Triggered by Webhook
- Verify Jenkins is publicly accessible from GitHub
- Check webhook delivery in GitHub repository settings
- Verify the webhook URL is correct

---

## Next Steps

1. **Auto-deploy**: Extend the pipeline to deploy to a staging/production environment
2. **Notifications**: Add Slack/email notifications on pipeline success/failure
3. **Quality Checks**: Add SonarQube or CheckStyle for code quality
4. **Registry Mirror**: Use a private Docker registry instead of Docker Hub

---

## References

- GitHub Actions: https://docs.github.com/en/actions
- Jenkins Declarative Pipeline: https://www.jenkins.io/doc/book/pipeline/
- Docker Hub: https://docs.docker.com/docker-hub/

