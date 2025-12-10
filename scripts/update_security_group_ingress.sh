#!/bin/bash
# Script to update Security Group Ingress rules for RDP access.

if [ -z "$1" ] || [ -z "$2" ] || [ -z "$3" ]; then
    echo "Usage: $0 <SECURITY_GROUP_ID> <OLD_IP_ADDRESS> <NEW_IP_ADDRESS>"
    exit 1
fi

SECURITY_GROUP_ID=$1
OLD_IP_ADDRESS=$2
NEW_IP_ADDRESS=$3

echo "Revoking old IP address ($OLD_IP_ADDRESS) from Security Group $SECURITY_GROUP_ID..."
aws ec2 revoke-security-group-ingress \
    --group-id "$SECURITY_GROUP_ID" \
    --protocol tcp \
    --port 3389 \
    --cidr "$OLD_IP_ADDRESS/32"

if [ $? -ne 0 ]; then
    echo "Warning: Could not revoke old IP address. It might not exist or an error occurred."
fi

echo "Authorizing new IP address ($NEW_IP_ADDRESS) for Security Group $SECURITY_GROUP_ID..."
aws ec2 authorize-security-group-ingress \
    --group-id "$SECURITY_GROUP_ID" \
    --protocol tcp \
    --port 3389 \
    --cidr "$NEW_IP_ADDRESS/32"

if [ $? -ne 0 ]; then
    echo "Error: Failed to authorize new IP address."
    exit 1
fi

echo "Security Group $SECURITY_GROUP_ID updated successfully."
echo "RDP access (Port 3389) is now authorized for $NEW_IP_ADDRESS."
