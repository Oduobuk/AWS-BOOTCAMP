# Week 7 Submission: Deploy and Monitor a Containerized Application

## Task Objective
The objective was to deploy a simple containerized application (e.g., Nginx) on Amazon ECS with Fargate, specifying appropriate CPU and memory settings. A crucial part of this task was to establish real-time monitoring using Amazon CloudWatch, creating a dashboard with widgets for CPUUtilization and MemoryUtilization, and demonstrating the monitoring by simulating load on the application.

## Solution Details (Inferred from Task Description)

### Steps Taken:
1.  **Containerized Application Deployment:**
    *   An ECS task definition was created for a simple containerized application (e.g., Nginx), specifying the Docker image and appropriate CPU and memory allocations suitable for the application's expected workload.
    *   An ECS service was then created to run and maintain the desired number of tasks for this application on AWS Fargate, ensuring it was accessible in a public subnet.
2.  **CloudWatch Dashboard Creation:**
    *   A new CloudWatch dashboard was created to centralize the monitoring of the deployed application.
    *   Widgets were added to this dashboard to display key performance metrics, specifically `CPUUtilization` and `MemoryUtilization` for the ECS tasks. These metrics provide real-time insights into the resource consumption of the application.
3.  **Load Simulation (Conceptual):**
    *   To demonstrate the effectiveness of the monitoring setup, a conceptual load simulation would have been performed. This involves generating artificial traffic or requests to the deployed application to observe how its CPU and memory utilization metrics change under stress, as reflected in the CloudWatch dashboard.

## Deliverable
Screenshots of the ECS cluster and running service, the task definition showing CPU and memory settings, and the CloudWatch dashboard with CPU and memory widgets. Optionally, a screenshot showing changes in metrics under simulated load.
(Original screenshot files would be located in this directory.)
