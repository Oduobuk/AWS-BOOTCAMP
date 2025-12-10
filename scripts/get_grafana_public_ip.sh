#!/bin/bash
# Script to get the public IP of the running Grafana ECS task.

CLUSTER_NAME="csn-bootcamp-week5-cluster"
SERVICE_NAME="grafana-service"

echo "Getting public IP for Grafana service '$SERVICE_NAME' in cluster '$CLUSTER_NAME'..."

TASK_ARN=$(aws ecs list-tasks --cluster "$CLUSTER_NAME" --service-name "$SERVICE_NAME" --query "taskArns[0]" --output text)
if [ -z "$TASK_ARN" ]; then
    echo "Error: No running tasks found for service '$SERVICE_NAME'."
    exit 1
fi

ENI_ID=$(aws ecs describe-tasks --cluster "$CLUSTER_NAME" --tasks "$TASK_ARN" \
    --query "tasks[0].attachments[?type=='ElasticNetworkInterface'].details[?name=='networkInterfaceId'].value" \
    --output text)
if [ -z "$ENI_ID" ]; then
    echo "Error: Could not find Elastic Network Interface ID for task '$TASK_ARN'."
    exit 1
fi

PUBLIC_IP=$(aws ec2 describe-network-interfaces --network-interface-ids "$ENI_ID" \
    --query "NetworkInterfaces[0].Association.PublicIp" --output text)
if [ -z "$PUBLIC_IP" ]; then
    echo "Error: Could not find Public IP for ENI '$ENI_ID'."
    exit 1
fi

echo "Grafana Public IP: $PUBLIC_IP"
