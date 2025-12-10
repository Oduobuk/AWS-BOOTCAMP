# Week 4 Submission: Multi-VPC Architecture

## Task Objective
The objective was to design and implement a multi-VPC architecture in AWS. This involved creating two distinct Virtual Private Clouds (VPC-A: 10.10.0.0/16, VPC-B: 10.20.0.0/16), each configured with both public and private subnets. A crucial part of the task was to establish a VPC peering connection between these two VPCs and update their respective route tables to ensure seamless traffic flow.

## Solution Details

### Steps Taken:
1.  **VPC Creation:** Two VPCs were created with specified CIDR blocks and tagged for easy identification.
    *   `aws ec2 create-vpc --cidr-block 10.10.0.0/16 --tag-specifications 'ResourceType=vpc,Tags=[{Key=Name,Value=VPC-A}]'` (VPC-A: `vpc-0da6743fa514956da`)
    *   `aws ec2 create-vpc --cidr-block 10.20.0.0/16 --tag-specifications 'ResourceType=vpc,Tags=[{Key=Name,Value=VPC-B}]'` (VPC-B: `vpc-09d91bdc2c5bd2de4`)
2.  **Subnet Creation:** For each VPC, a public and a private subnet were created with appropriate CIDR blocks and tags.
    *   For VPC-A: `10.10.1.0/24` (Public), `10.10.2.0/24` (Private)
    *   For VPC-B: `10.20.1.0/24` (Public), `10.20.2.0/24` (Private)
3.  **VPC Peering Connection Establishment:** A peering connection was initiated from VPC-A to VPC-B and subsequently accepted by VPC-B.
    *   `aws ec2 create-vpc-peering-connection --vpc-id vpc-0da6743fa514956da --peer-vpc-id vpc-09d91bdc2c5bd2de4 --tag-specifications 'ResourceType=vpc-peering-connection,Tags=[{Key=Name,Value=VPC-A-to-VPC-B-Peering}]'` (Peering Connection ID: `pcx-08f89d61d0bc72d2a`)
    *   `aws ec2 accept-vpc-peering-connection --vpc-peering-connection-id pcx-08f89d61d0bc72d2a`
4.  **Route Table Updates:** The main route tables for both VPCs were updated to include routes to the peered VPC's CIDR block, directing traffic through the established peering connection.
    *   Route from VPC-A (`rtb-0cc77e893d34f97a9`) to VPC-B's CIDR (`10.20.0.0/16`) via `pcx-08f89d61d0bc72d2a`.
    *   Route from VPC-B (`rtb-0abb53960f8bc5892`) to VPC-A's CIDR (`10.10.0.0/16`) via `pcx-08f89d61d0bc72d2a`.

## Deliverable
Screenshots showing the two VPCs and their CIDR blocks, the public and private subnets in each VPC, the active VPC peering connection, and the route tables with routes pointing to the other VPC's CIDR block through the peering connection.
(Original screenshot files would be located in this directory.)
