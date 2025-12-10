# Week 6 Submission: Deploy Metabase with ECS and RDS

## Task Objective
The objective was to deploy Metabase, an open-source business intelligence tool, on Amazon ECS using the Fargate launch type and connect it to a PostgreSQL database hosted on Amazon RDS. This required careful configuration of environment variables for database connectivity and ensuring secure communication between the ECS tasks and the RDS instance within the same VPC.

## Solution Details

### Steps Taken:
1.  **RDS PostgreSQL Instance Creation:** A PostgreSQL database instance named `metabase-db` was created with specified allocated storage, instance class, engine version, master username, and password. It was configured as `no-publicly-accessible` for enhanced security.
    *   `aws rds create-db-instance --db-instance-identifier metabase-db --allocated-storage 20 --db-instance-class db.t3.micro --engine postgres --engine-version 13.16 --master-username metabaseuser --master-user-password metabasepassword --no-publicly-accessible`
2.  **Security Group Creation:** Two new security groups were created within the default VPC: one for the RDS instance (`metabase-rds-sg`) and another for the Metabase ECS tasks (`metabase-ecs-sg`).
3.  **RDS Security Group Ingress Configuration:** An inbound rule was added to the `metabase-rds-sg` to allow TCP traffic on port 5432 (PostgreSQL default) specifically from the `metabase-ecs-sg`. This ensures only Metabase tasks can connect to the database.
    *   `aws ec2 authorize-security-group-ingress --group-id <METABASE_RDS_SG_ID> --protocol tcp --port 5432 --source-group <METABASE_ECS_SG_ID>`
4.  **Metabase Task Definition (Initial):** An initial `metabase-task-definition.json` was created, specifying the `metabase/metabase` Docker image and environment variables for database connection, including a placeholder for the RDS endpoint. This definition was registered with ECS.
5.  **RDS Instance Availability & Endpoint Retrieval:** The RDS instance status was monitored until it became `available`. The RDS endpoint address was then retrieved using the AWS CLI.
    *   `aws rds describe-db-instances --db-instance-identifier metabase-db --query "DBInstances[0].Endpoint.Address" --output text`
6.  **Metabase Task Definition Update & Re-registration:** The `metabase-task-definition.json` file was updated with the actual RDS endpoint using the `replace` tool, and the task definition was re-registered with ECS (resulting in a new revision, e.g., `metabase-task:2`).
7.  **ECS Service Creation:** An ECS service named `metabase-service` was created, configured to use the updated Metabase task definition, Fargate launch type, and run in a public subnet with a public IP assigned, associated with the `metabase-ecs-sg`.
8.  **Metabase Public IP Retrieval:** The public IP address of the running Metabase task was retrieved to access the Metabase setup screen.

## Deliverable
Screenshots showing the RDS PostgreSQL instance details, the ECS task definition and running service, the security group rules allowing traffic from ECS to RDS on port 5432, and the Metabase setup screen confirming a successful connection to the database.
(Original screenshot files would be located in this directory.)
