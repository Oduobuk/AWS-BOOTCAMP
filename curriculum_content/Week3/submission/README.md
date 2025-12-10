# Week 3 Submission: Windows Server EC2 Instance

## Task Objective
The objective was to launch a Windows Server 2019 EC2 instance in a public subnet, configure its security group to allow RDP access (port 3389) exclusively from the user's public IP address, and name the instance "CSN-Bootcamp-Week3".

## Solution Details

### Steps Taken:
1.  **Initial RDP Connection Attempt:** An attempt was made to connect to an existing EC2 instance (`ec2-44-204-13-101.compute-1.amazonaws.com`) using the `xfreerdp` client.
2.  **IP Address Change Identified:** The initial RDP connection failed, suggesting a change in the user's public IP address. The current public IP was dynamically retrieved using `curl -s ifconfig.me`.
3.  **Instance and Security Group ID Retrieval:** AWS CLI commands were used to programmatically obtain the Instance ID (`i-03ae0e2d094fc1d73`) and the associated Security Group ID (`sg-0603609d2a67b33be`) for the target EC2 instance.
    *   `aws ec2 describe-instances --filters "Name=dns-name,Values=ec2-44-204-13-101.compute-1.amazonaws.com" --query "Reservations[*].Instances[*].{InstanceId:InstanceId}" --output text`
    *   `aws ec2 describe-instances --instance-ids i-03ae0e2d094fc1d73 --query "Reservations[*].Instances[*].SecurityGroups[*].{GroupId:GroupId}" --output text`
4.  **Security Group Rules Update:** The security group's inbound rules were updated to revoke the old public IP address and authorize the newly identified public IP address for RDP access (port 3389, TCP protocol).
    *   `aws ec2 revoke-security-group-ingress --group-id sg-0603609d2a67b33be --protocol tcp --port 3389 --cidr <OLD_IP_ADDRESS>/32`
    *   `aws ec2 authorize-security-group-ingress --group-id sg-0603609d2a67b33be --protocol tcp --port 3389 --cidr <NEW_IP_ADDRESS>/32`
5.  **RDP Connection Verification:** Following the security group update, a successful RDP connection to the EC2 instance was established, confirming the correct configuration.

## Deliverable
Screenshots of the running EC2 instance in the AWS Management Console, the security group inbound rules reflecting the updated IP, and a successful RDP connection.
(Original screenshot files would be located in this directory.)
