# Week 6: Deploying Metabase with Amazon ECS and RDS

## Overview

Building on the containerization skills from the previous week, Week 6 introduces a stateful component to our architecture. The task is to deploy Metabase, a popular open-source business intelligence tool, on Amazon ECS with Fargate. The key challenge and learning objective of this week is to connect the stateless Metabase application container to a persistent, stateful database backend using Amazon RDS for PostgreSQL. This setup is a classic example of a two-tier web application architecture on AWS.

## Learning Objectives

-   Understand how to deploy a stateful application using a combination of stateless containers (ECS) and a managed database service (RDS).
-   Learn to provision a managed PostgreSQL database using Amazon RDS.
-   Configure secure network communication between an ECS task and an RDS instance within the same VPC.
-   Master the use of Security Groups to create a precise firewall rule, allowing the application tier to access the database tier.
-   Utilize ECS Task Definition environment variables to securely pass database connection details (like hostname, username, and password) to the application container.

## Key Services & Concepts

### Services

-   **Amazon ECS (Elastic Container Service)**: The service used to orchestrate the Metabase Docker container.
-   **AWS Fargate**: The serverless compute engine that runs the Metabase container without requiring us to manage the underlying EC2 instances.
-   **Amazon RDS (Relational Database Service)**: A managed database service that simplifies the setup, operation, and scaling of a relational database. We will use it to create and manage a PostgreSQL database instance.
-   **Security Groups**: Used as virtual firewalls to control network traffic. A crucial part of this task is creating one security group for the ECS task and another for the RDS instance, and then configuring them to allow the ECS task to communicate with the RDS instance on the PostgreSQL port.

### Concepts

-   **ECS Task**: A running instance of our Metabase application, as defined in the task definition.
-   **RDS Instance**: A managed database environment running in the cloud. Our RDS instance will run the PostgreSQL engine and store all of Metabase's application data (users, dashboards, questions, etc.).
-   **PostgreSQL**: A powerful, open-source object-relational database system that Metabase uses for its application database.
-   **Environment Variables**: The primary mechanism for passing configuration from the AWS infrastructure layer to the application running inside the container. We will use them to inject the RDS database endpoint, username, password, and database name into the Metabase container at runtime.
-   **Database Connectivity**: The process of the Metabase application establishing a network connection to the PostgreSQL database on RDS. This requires proper security group configuration and correct connection details.
-   **VPC (Virtual Private Cloud)**: The isolated network environment where both our ECS task and RDS instance will be launched. Placing them in the same VPC is essential for secure and low-latency communication using private IP addresses.

## Deliverables

To successfully complete this week's assignment, you must provide four screenshots:

1.  A screenshot of the **RDS PostgreSQL instance** details page, showing its status as "Available" and its connection endpoint.
2.  A screenshot of the **ECS Task Definition** and the running **ECS Service** for Metabase.
3.  A screenshot of the **inbound rules for the RDS security group**, clearly showing a rule that allows traffic on the PostgreSQL port (`5432`) specifically from the security group of the ECS task.
4.  A screenshot of the **Metabase setup screen** loaded in your browser, where you are configuring the connection to your RDS database, demonstrating that the application has launched successfully.

## Getting Started

1.  **Create an RDS Database**:
    -   Navigate to the **RDS Dashboard**.
    -   Create a new PostgreSQL database. Use the "Free tier" template if available.
    -   Set a master username and password. **Store these credentials securely.**
    -   Ensure the database is created in your default VPC.
    -   Create a new security group for the RDS instance (e.g., `rds-sg`).
2.  **Configure Security Groups**:
    -   Create a new security group for the ECS task (e.g., `ecs-metabase-sg`). Allow inbound traffic on port `3000` from `0.0.0.0/0`.
    -   Modify the inbound rules of the `rds-sg` to allow traffic on port `5432` from the `ecs-metabase-sg` as the source.
3.  **Create an ECS Task Definition and Service**:
    -   Navigate to the **ECS Dashboard**.
    -   Create a new Task Definition for Fargate.
    -   Use the `metabase/metabase:latest` Docker image.
    -   In the "Environment variables" section, add the following keys and the corresponding values from your RDS setup:
        -   `MB_DB_TYPE`: `postgres`
        -   `MB_DB_DBNAME`: The database name you chose.
        -   `MB_DB_PORT`: `5432`
        -   `MB_DB_USER`: The master username.
        -   `MB_DB_PASS`: The master password.
        -   `MB_DB_HOST`: The RDS instance endpoint.
    -   Create a Service using this task definition, placing it in a public subnet of your default VPC and attaching the `ecs-metabase-sg`.
4.  **Verify and Submit**:
    -   Once the task is running, get its public IP and access `http://<Your-Task-Public-IP>:3000`.
    -   You should see the Metabase setup page.
    -   Capture the required screenshots for submission.