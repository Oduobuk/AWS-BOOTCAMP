#!/bin/bash
# Script to create and configure security group for Grafana.

SG_NAME="grafana-sg"
SG_DESCRIPTION="Grafana Security Group"
VPC_ID=$(aws ec2 describe-vpcs --filters "Name=isDefault,Values=true" --query "Vpcs[0].VpcId" --output text)

if [ -z "$VPC_ID" ]; then
    echo "Error: Could not find default VPC ID."
    exit 1
fi

echo "Creating security group '$SG_NAME' in VPC '$VPC_ID'..."
SG_ID=$(aws ec2 create-security-group \
    --group-name "$SG_NAME" \
    --description "$SG_DESCRIPTION" \
    --vpc-id "$VPC_ID" \
    --query "GroupId" --output text)

if [ $? -ne 0 ]; then
    echo "Error: Failed to create security group."
    exit 1
fi
echo "Security Group ID: $SG_ID"

echo "Authorizing inbound TCP port 3000 from 0.0.0.0/0 for '$SG_NAME'..."
aws ec2 authorize-security-group-ingress \
    --group-id "$SG_ID" \
    --protocol tcp \
    --port 3000 \
    --cidr 0.0.0.0/0

if [ $? -ne 0 ]; then
    echo "Error: Failed to authorize ingress rule."
    exit 1
fi

echo "Security Group '$SG_NAME' configured successfully."
echo "Security Group ID: $SG_ID"
