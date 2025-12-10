#!/bin/bash
# Script to create an ECS cluster.

CLUSTER_NAME="csn-bootcamp-week5-cluster"

echo "Creating ECS cluster: $CLUSTER_NAME..."
aws ecs create-cluster --cluster-name "$CLUSTER_NAME"

if [ $? -ne 0 ]; then
    echo "Error: Failed to create ECS cluster."
    exit 1
fi

echo "ECS cluster '$CLUSTER_NAME' created successfully."
