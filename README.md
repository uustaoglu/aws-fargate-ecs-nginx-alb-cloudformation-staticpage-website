# AWS Fargate Static Website Demo

## Overview

This repository demonstrates deploying a simple static portfolio website (single index.html file) on AWS Fargate using Amazon ECS (serverless containers) with NGINX as the web server, behind an Application Load Balancer.

The infrastructure is fully managed via CloudFormation (Infrastructure as Code).

**Main purpose**: Showcase containerization, ECS Fargate, ECR, ALB, and responsible IaC practices.

**Live URL** (after deployment):  
http://ALB-DNS-Name-from-CloudFormation-Outputs  
(Only exists while the stack is running – clean up immediately after testing!)

## Message to Future Employers

To my future employer,

I have started this repository to demonstrate my commitment to learning, improving my skills, and gaining hands-on experience with modern AWS services.

Hello! 😊

I used Grok (built by xAI) as my development companion throughout this project to show my willingness to leverage AI tools effectively in real-world cloud development.

Thank you for considering my application!

## Project Structure

        .
        ├── Dockerfile                  # Builds NGINX container with static files
        ├── html/
        │   └── index.html              # Your portfolio static page
        ├── fargate-static-site.yaml    # CloudFormation template (ECS + Fargate + ALB)
        └── README.md                   # This file

## Prerequisites

- AWS account (IAM user with AdministratorAccess for learning)
- AWS CLI configured (`aws configure`)
- Docker installed and running
- ECR repository created and Docker image pushed

## Deployment Steps (Summary)

1. Build & push Docker image to Amazon ECR
      ```bash
      docker build -t portfolio-static-nginx:latest .
      aws ecr get-login-password --region us-east-1 | docker login --username AWS --password-stdin 123123123123.dkr.ecr.us-east-1.amazonaws.com
      docker tag portfolio-static-nginx:latest 123123123123.dkr.ecr.us-east-1.amazonaws.com/portfolio-static-nginx:latest
      docker push 123123123123.dkr.ecr.us-east-1.amazonaws.com/portfolio-static-nginx:latest

2. Deploy the CloudFormation stack
    ```bash
      aws cloudformation create-stack \
        --stack-name portfolio-fargate-iac \
        --template-body file://fargate-static-site.yaml \
        --capabilities CAPABILITY_NAMED_IAM \
        --region us-east-1 \
        --parameters \
            ParameterKey=ImageUri,ParameterValue=123123123123.dkr.ecr.us-east-1.amazonaws.com/portfolio-static-nginx:latest \
            ParameterKey=VpcId,ParameterValue=vpc-123123123123 \
            ParameterKey=SubnetIds,ParameterValue="subnet-123123123123\,subnet-456456456456" \
            ParameterKey=ClusterName,ParameterValue=portfolio-fargate-cluster
3. Wait for CREATE_COMPLETE (~5–10 minutes)
4. Get the URL from Outputs → ALBDnsName
5. Test: open http://ALB-DNS in browser


## Scale down the service (stop running containers)
1. Scale down the service
    ```bash
        aws ecs update-service \
          --cluster portfolio-fargate-cluster \
          --service portfolio-service \
          --desired-count 0 \
          --region us-east-1

2. Wait 1–2 minutes

3. Delete the CloudFormation stack (removes everything)

    ```bash
    aws cloudformation delete-stack \
      --stack-name portfolio-fargate-iac \
      --region us-east-1

4. (Optional) Delete ECR repository

    ```bash
    aws ecr delete-repository \
      --repository-name portfolio-static-nginx \
      --force \
      --region us-east-1

5. Verify (should error = stack gone)

    ```bash
    aws cloudformation describe-stacks --stack-name portfolio-fargate-iac --region us-east-1

## Technologies Used

- AWS ECS (Fargate launch type)
- Amazon ECR
- Application Load Balancer (ALB)
- AWS CloudFormation (IaC)
- NGINX (alpine)
- Docker
- AWS CLI

Created in January 2026 as part of my AWS Skill Demonstration and job preparation.

