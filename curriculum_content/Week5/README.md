# Week 5: Deploying Grafana on Amazon ECS with Fargate

## Overview

Week 5 introduces the world of containerization and orchestration on AWS. The task is to deploy Grafana, a popular open-source analytics and monitoring platform, as a containerized application using Amazon Elastic Container Service (ECS). We will leverage the AWS Fargate launch type, which provides a "serverless" container experience, abstracting away the underlying server infrastructure. This week is a crucial step towards understanding modern, cloud-native application deployment.

## Learning Objectives

-   Gain a practical understanding of container orchestration with Amazon ECS.
-   Learn the benefits of serverless container deployment with AWS Fargate.
-   Understand the core components of an ECS deployment: Clusters, Task Definitions, and Services.
-   Learn how to create a Task Definition to run a third-party Docker image (Grafana).
-   Configure network access for a containerized application using Security Groups and Port Mappings.
-   Launch and access a running containerized application from a public IP address.

## Key Services & Concepts

### Services

-   **Amazon ECS (Elastic Container Service)**: A fully managed container orchestration service that makes it easy to deploy, manage, and scale containerized applications. ECS integrates deeply with the rest of the AWS platform to provide a secure and easy-to-use solution for running containers at scale.

-   **AWS Fargate**: A serverless compute engine for containers. Fargate removes the need to provision and manage servers, lets you specify and pay for resources per application, and improves security through application isolation by design.

-   **Security Groups**: Functioning as a virtual firewall, Security Groups are used here to control inbound traffic to the Fargate task. We will configure a rule to allow access to the Grafana web interface.

### Concepts

-   **ECS Cluster**: A logical grouping of tasks or services. With the Fargate launch type, the cluster manages the networking and isolation for your tasks but you do not manage the underlying EC2 instances.

-   **Task Definition**: This is the blueprint for your application. It's a text file in JSON format that describes one or more containers. For this task, it will specify the `grafana/grafana` Docker image, the required CPU and memory, and the necessary port mappings.

-   **Docker Image**: A lightweight, standalone, executable package that includes everything needed to run a piece of software, including the code, a runtime, libraries, environment variables, and config files. We will use the official Grafana image from Docker Hub.

-   **Port Mapping**: This process links the container's port to a port on the host network, allowing external traffic to reach the application. Grafana runs on port `3000` inside its container, so we will map this to allow access from the internet.

-   **Public Subnet**: A subnet that has a route to an Internet Gateway. To make Grafana accessible over the internet, its task must be launched in a public subnet and be assigned a public IP address.

-   **Inbound Traffic**: Network traffic that originates from an external source (like your web browser) and is destined for a resource within your VPC (like the Grafana task).

## Deliverables

To complete this week's assignment, you need to provide the following four screenshots:

1.  A screenshot of your **ECS Cluster** showing the running Grafana service.
2.  A screenshot of the **Task Definition**, clearly showing that it is configured to use the `grafana/grafana` Docker image.
3.  A screenshot of the **Security Group's inbound rules**, showing that TCP port `3000` is open to the public (`0.0.0.0/0`).
4.  A screenshot of the **Grafana login page** successfully loaded in your web browser, accessed via the public IP of the running task.

## Getting Started

1.  Navigate to the **Amazon ECS** service in the AWS Management Console.
2.  Create a new **ECS Cluster**, selecting the "Networking only" template powered by AWS Fargate.
3.  Create a new **Task Definition**.
    -   Select the Fargate launch type.
    -   In the container definitions, add a container using the `grafana/grafana` image.
    -   Configure a port mapping to expose container port `3000`.
    -   Assign appropriate CPU and memory resources.
4.  Create a new **Security Group** that allows inbound TCP traffic on port `3000` from `0.0.0.0/0`.
5.  Create a new **Service** within your cluster.
    -   Select the Task Definition you just created.
    -   Choose a public subnet from your default VPC.
    -   Enable "Auto-assign public IP".
    -   Attach the security group you created.
6.  Once the service is running and the task is in the "RUNNING" state, find the public IP of the task.
7.  Access the Grafana UI by navigating to `http://<Your-Task-Public-IP>:3000` in your browser.
8.  Capture the required screenshots for submission.