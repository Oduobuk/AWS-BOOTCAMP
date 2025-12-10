#!/bin/bash
# Script to get Instance ID and Security Group ID for a given EC2 instance DNS name.

if [ -z "$1" ]; then
    echo "Usage: $0 <EC2_INSTANCE_DNS_NAME>"
    exit 1
fi

EC2_INSTANCE_DNS_NAME=$1

echo "Getting Instance ID for $EC2_INSTANCE_DNS_NAME..."
INSTANCE_ID=$(aws ec2 describe-instances \
    --filters "Name=dns-name,Values=$EC2_INSTANCE_DNS_NAME" \
    --query "Reservations[*].Instances[*].{InstanceId:InstanceId}" \
    --output text)

if [ -z "$INSTANCE_ID" ]; then
    echo "Error: Could not find Instance ID for $EC2_INSTANCE_DNS_NAME."
    exit 1
fi
echo "Instance ID: $INSTANCE_ID"

echo "Getting Security Group ID for Instance ID: $INSTANCE_ID..."
SECURITY_GROUP_ID=$(aws ec2 describe-instances \
    --instance-ids "$INSTANCE_ID" \
    --query "Reservations[*].Instances[*].SecurityGroups[*].{GroupId:GroupId}" \
    --output text)

if [ -z "$SECURITY_GROUP_ID" ]; then
    echo "Error: Could not find Security Group ID for Instance ID: $INSTANCE_ID."
    exit 1
fi
echo "Security Group ID: $SECURITY_GROUP_ID"

echo "Instance ID: $INSTANCE_ID"
echo "Security Group ID: $SECURITY_GROUP_ID"
