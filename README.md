# Automated Cloud CI/CD Pipeline (`hussain-cicd-app`)

End-to-end automated CI/CD pipeline built and deployed on **AWS EC2** by **Hussain Khalid**.

## Architecture Flow

```text
GitHub (main branch)
   │  [GitHub Push Webhook]
   ▼
Jenkins CI Server (AWS EC2 :8080)
   ├──► Stage 1: Checkout Source Code
   ├──► Stage 2: SonarQube Static Code Analysis (:9000)
   └──► Stage 3: SSH Build & Deploy Docker Container (:8081)
