# oddball-code-challenge-repo-1773930912266-mcmillan-jr-devops-engineer

# DevOps Coding Challenge

## Problem Description
Logan, this coding challenge is designed for a **Jr devops engineer** position and is intentionally scoped for a **junior level** candidate to complete in about 90 minutes.

Your task is to improve and validate a small infrastructure-as-code and containerization setup for a simple AWS-based application environment. The challenge focuses on core DevOps skills relevant to the role, especially **Terraform**, **AWS**, **EC2**, **S3**, **RDS**, and **Docker**.

You are provided with starter files that define:
- A basic Terraform configuration for AWS infrastructure
- A small Dockerized Node.js health-check application
- Minimal project configuration to run the app locally

Your goal is to review the starter project and complete the missing infrastructure and application tasks so the solution reflects a practical, entry-level DevOps workflow.

## Requirements
Complete the following tasks:

1. **Terraform Infrastructure Updates**
   - Review the Terraform in `infra/main.tf`.
   - Ensure it provisions:
     - One **EC2** instance
     - One **S3** bucket
     - One **RDS** instance
   - Add reasonable tags for all AWS resources.
   - Keep the configuration simple and readable.

2. **Variables and Outputs**
   - Use Terraform variables where appropriate for reusable values such as region, instance type, and database settings.
   - Add outputs for:
     - EC2 public IP
     - S3 bucket name
     - RDS endpoint

3. **Docker Task**
   - Review the provided Docker setup.
   - Build and run the application locally using Docker.
   - Ensure the container starts successfully and exposes the app on port `3000`.

4. **Application Configuration**
   - The app should return a JSON response from the health endpoint.
   - Update the response if needed so it includes environment information relevant to deployment.

5. **Documentation**
   - Briefly document in your submission:
     - How to run the app locally
     - How to initialize and apply Terraform
     - Any assumptions or simplifications you made

## Technical Specifications
- Estimated completion time: **90 minutes**
- Use the provided starter files:
  - `package.json`
  - `src/index.js`
  - `Dockerfile`
  - `infra/main.tf`
  - `infra/variables.tf`
- AWS services in scope:
  - **EC2**
  - **S3**
  - **RDS**
- Infrastructure tool:
  - **Terraform**
- Container tool:
  - **Docker**
- Application runtime:
  - **Node.js**
- Keep the solution at an entry-level complexity appropriate for a Jr devops engineer role.

## Evaluation Criteria
Your submission will be evaluated based on:

1. **Correctness**
   - Terraform syntax is valid
   - Infrastructure resources are defined correctly
   - Docker image builds and runs successfully

2. **DevOps Fundamentals**
   - Demonstrates basic understanding of Terraform structure
   - Uses variables and outputs appropriately
   - Shows awareness of deployable application setup

3. **Code Quality**
   - Clear, readable, and organized configuration
   - Sensible defaults and naming
   - Clean, maintainable changes

4. **Practicality**
   - Solution is realistic for a junior engineer
   - Scope is appropriate for a 90-minute exercise

## Submission Instructions
Please submit:

1. Your completed project files
2. A short note including:
   - Commands used to run the app locally
   - Commands used for Terraform (`init`, `plan`, `apply`)
   - Any assumptions you made

If you cannot fully complete every task, include your partial solution and explain what you would do next.