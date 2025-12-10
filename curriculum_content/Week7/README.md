# Week 7: Monitoring Containerized Applications with CloudWatch

## Overview

Week 7 shifts our focus from deployment to operations, specifically the critical practice of monitoring. This week's task is to deploy a simple containerized application (like Nginx or Grafana) on Amazon ECS with Fargate and then build a robust monitoring solution using Amazon CloudWatch. You will create a custom CloudWatch Dashboard to visualize key performance metrics like CPU and Memory utilization. The exercise also involves simulating load on the application to observe how these metrics respond in real-time, providing a practical understanding of performance monitoring.

## Learning Objectives

-   Reinforce knowledge of deploying containerized applications with ECS and Fargate.
-   Gain a deep understanding of Amazon CloudWatch as a monitoring and observability service.
-   Learn how to create and customize CloudWatch Dashboards for specific monitoring needs.
-   Identify and track key performance indicators (KPIs) for containerized services, specifically CPU and Memory Utilization.
-   Understand how to add metric widgets to a dashboard and configure their appearance.
-   Learn the importance of load testing and how to observe its impact on application performance metrics.

## Key Services & Concepts

### Services

-   **Amazon ECS (Elastic Container Service)**: The container orchestration service used to run our application.
-   **AWS Fargate**: The serverless compute engine that powers our ECS task, abstracting away the underlying infrastructure.
-   **Amazon CloudWatch**: A comprehensive monitoring service for AWS cloud resources and the applications you run on AWS. CloudWatch collects and tracks metrics, collects and monitors log files, sets alarms, and automatically reacts to changes in your AWS resources.

### Concepts

-   **Containerized Application**: An application, such as Nginx or Grafana, packaged into a lightweight, portable Docker container.
-   **CPU Utilization**: A critical performance metric that represents the percentage of the total allocated CPU units that are currently in use by your ECS task. Monitoring this helps you understand if your task is under-provisioned (leading to performance issues) or over-provisioned (leading to unnecessary costs).
-   **Memory Utilization**: A metric that shows the percentage of memory allocated to your ECS task that is currently being used. Spikes in memory utilization can indicate memory leaks or a need to allocate more memory to the task.
-   **CloudWatch Dashboard**: A customizable page in the CloudWatch console where you can assemble and view various metrics and logs from your AWS resources. Dashboards provide a single-pane-of-glass view of the health and performance of your applications.
-   **Widgets**: The building blocks of a CloudWatch Dashboard. Each widget can display a specific metric (e.g., a line graph of CPU Utilization), a set of logs, or the status of an alarm.
-   **Simulated Load**: The process of intentionally generating traffic or workload for your application. This is a common practice in performance testing to see how the system behaves under stress and to ensure it can scale appropriately.

## Deliverables

To complete this week's assignment, you need to provide the following screenshots:

1.  A screenshot of your **ECS Cluster** with the running service for your chosen application.
2.  A screenshot of the **Task Definition**, highlighting the configured CPU and memory allocations.
3.  A screenshot of your custom **CloudWatch Dashboard**, clearly showing the widgets for both **CPU Utilization** and **Memory Utilization** for your ECS service.
4.  (Optional but recommended) A screenshot of the dashboard widgets showing a noticeable change in the metrics while you are applying a **simulated load** to your application.

## Getting Started

1.  **Deploy an Application**:
    -   Follow a similar process to Week 5 or 6 to deploy a simple containerized application like `nginx` or `grafana/grafana` on ECS with Fargate.
    -   Ensure it's in a public subnet with a public IP so you can access it to generate load.
2.  **Create a CloudWatch Dashboard**:
    -   Navigate to the **CloudWatch** service in the AWS Management Console.
    -   Go to **Dashboards** and create a new dashboard.
    -   Add a new widget. Select "Metrics" as the widget type.
    -   Browse to the **ECS > ClusterName > ServiceName** metrics.
    -   Select the `CPUUtilization` metric for your service and add it to the dashboard.
    -   Repeat the process to add another widget for the `MemoryUtilization` metric.
    -   Organize and save your dashboard.
3.  **Simulate Load**:
    -   Access your application's public IP address repeatedly in your browser. For a more significant load, you can use a simple script or a tool like Apache Bench (ab) to send multiple concurrent requests.
    -   Observe the `CPUUtilization` and `MemoryUtilization` graphs on your CloudWatch Dashboard. You should see them rise in response to the load.
4.  **Capture and Submit**:
    -   Take the required screenshots of your ECS setup and your completed CloudWatch Dashboard.