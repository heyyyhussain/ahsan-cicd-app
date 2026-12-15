# Automated Cloud CI/CD Pipeline (`ahsan-cicd-pipeline`)

End-to-end automated CI/CD release pipeline built and deployed on **AWS EC2** by **Ahsan Saleem**.

## Architecture Flow

```text
GitHub (main branch)
   │  [GitHub Push Webhook]
   ▼
Jenkins CI Server (AWS EC2 :8080)
   ├──► Stage 1: Checkout Source Code
   ├──► Stage 2: SonarQube Static Code Analysis (:9000)
   └──► Stage 3: SSH Build & Deploy Docker Container (:8081)
