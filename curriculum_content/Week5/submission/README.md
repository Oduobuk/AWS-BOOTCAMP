# Week 5 Submission: Deploy Grafana with ECS and Fargate

## Task Objective
The objective was to deploy Grafana, an open-source analytics and monitoring solution, using Amazon ECS with the Fargate launch type. This involved configuring an ECS task definition with the `grafana/grafana` Docker image, exposing port 3000, and ensuring the associated security group allowed inbound traffic on port 3000 from the internet.

## Solution Details

### Steps Taken:
1.  **ECS Cluster Creation:** An ECS cluster named `csn-bootcamp-week5-cluster` was created to host the Grafana service.
    *   `aws ecs create-cluster --cluster-name csn-bootcamp-week5-cluster`
2.  **Grafana Task Definition:** A task definition was prepared in a `grafana-task-definition.json` file, specifying the `grafana/grafana` Docker image, CPU, memory, and port 3000 mapping. This definition was then registered with ECS.
    *   `aws ecs register-task-definition --cli-input-json file:///home/david/grafana-task-definition.json`
3.  **Security Group Configuration:** A new security group (`grafana-sg`) was created within the default VPC. An inbound rule was added to this security group to permit TCP traffic on port 3000 from any IP address (`0.0.0.0/0`), allowing public access to Grafana.
    *   `aws ec2 create-security-group --group-name grafana-sg --description "Grafana Security Group" --vpc-id <DEFAULT_VPC_ID>`
    *   `aws ec2 authorize-security-group-ingress --group-id <GRAFANA_SG_ID> --protocol tcp --port 3000 --cidr 0.0.0.0/0`
4.  **ECS Service Creation:** An ECS service named `grafana-service` was created within the `csn-bootcamp-week5-cluster`. It was configured to use the registered Grafana task definition, launch with Fargate, and run in a public subnet with a public IP assigned.
    *   `aws ecs create-service --cluster csn-bootcamp-week5-cluster --service-name grafana-service --task-definition grafana-task --desired-count 1 --launch-type FARGATE --network-configuration "awsvpcConfiguration={subnets=[<PUBLIC_SUBNET_ID>],securityGroups=[<GRAFANA_SG_ID>],assignPublicIp=ENABLED}"`
5.  **Public IP Retrieval:** The public IP address of the running Grafana task was retrieved using a series of AWS CLI commands to identify the task ARN, network interface ID, and associated public IP. This IP was then used to access the Grafana login page.

## Deliverable
Screenshots showing the ECS cluster and running service, the task definition with the `grafana/grafana` image, the security group rule allowing port 3000 access, and the Grafana login page in a web browser.
(Original screenshot files would be located in this directory.)
