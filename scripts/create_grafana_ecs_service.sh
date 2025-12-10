#!/bin/bash
# Script to create Grafana ECS service.

CLUSTER_NAME="csn-bootcamp-week5-cluster"
SERVICE_NAME="grafana-service"
TASK_DEFINITION_FAMILY="grafana-task" # Assuming the family name from grafana-task-definition.json
DESIRED_COUNT=1

# Get the latest active task definition ARN
TASK_DEFINITION_ARN=$(aws ecs describe-task-definition --task-definition "$TASK_DEFINITION_FAMILY" --query "taskDefinition.taskDefinitionArn" --output text)
if [ -z "$TASK_DEFINITION_ARN" ]; then
    echo "Error: Could not find task definition ARN for family '$TASK_DEFINITION_FAMILY'."
    exit 1
fi

# Get a public subnet ID from the default VPC
PUBLIC_SUBNET_ID=$(aws ec2 describe-subnets \
    --filters "Name=vpc-id,Values=$(aws ec2 describe-vpcs --filters "Name=isDefault,Values=true" --query "Vpcs[0].VpcId" --output text)" \
    "Name=map-public-ip-on-launch,Values=true" \
    --query "Subnets[0].SubnetId" --output text)

if [ -z "$PUBLIC_SUBNET_ID" ]; then
    echo "Error: Could not find a public subnet ID in the default VPC."
    exit 1
fi

# Get the Grafana Security Group ID
SG_ID=$(aws ec2 describe-security-groups --group-names "grafana-sg" --query "SecurityGroups[0].GroupId" --output text)
if [ -z "$SG_ID" ]; then
    echo "Error: Could not find security group 'grafana-sg'."
    exit 1
fi

echo "Creating ECS service '$SERVICE_NAME' in cluster '$CLUSTER_NAME'ப்பான..."
aws ecs create-service \
    --cluster "$CLUSTER_NAME" \
    --service-name "$SERVICE_NAME" \
    --task-definition "$TASK_DEFINITION_ARN" \
    --desired-count "$DESIRED_COUNT" \
    --launch-type FARGATE \
    --network-configuration "awsvpcConfiguration={subnets=[$PUBLIC_SUBNET_ID],securityGroups=[$SG_ID],assignPublicIp=ENABLED}"

if [ $? -ne 0 ]; then
    echo "Error: Failed to create ECS service."
    exit 1
fi

echo "ECS service '$SERVICE_NAME' created successfully."
