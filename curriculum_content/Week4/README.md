# Week 4: Designing a Multi-VPC Network Architecture

## Overview

Week 4 expands on our networking knowledge by tackling a common real-world scenario: connecting multiple Virtual Private Clouds (VPCs). This week's task involves designing and implementing a multi-VPC architecture. You will create two distinct VPCs, each with its own public and private subnets. The core of the task is to establish a VPC Peering Connection between them and configure the route tables to allow seamless, private communication between resources in both networks.

## Learning Objectives

-   Master the creation and configuration of Amazon VPCs.
-   Understand the strategic use of public and private subnets for tiered application architectures.
-   Learn how to design and allocate non-overlapping CIDR blocks for multiple networks.
-   Implement VPC Peering as a method for inter-VPC communication.
-   Gain hands-on experience with route tables and how to manipulate them to direct traffic flow across peered VPCs.

## Key Services & Concepts

### Services

-   **Amazon VPC (Virtual Private Cloud)**: A service that provides a logically isolated section of the AWS Cloud where you can launch AWS resources in a virtual network that you define. You have complete control over your virtual networking environment, including selection of your own IP address range, creation of subnets, and configuration of route tables and network gateways.

### Concepts

-   **VPC (Virtual Private Cloud)**: An isolated virtual network dedicated to your AWS account. For this task, you will create two separate VPCs to simulate different environments (e.g., development and production, or two different business units).

-   **CIDR Block (Classless Inter-Domain Routing)**: A notation for defining a range of IP addresses. A critical aspect of this task is to assign non-overlapping CIDR blocks to your two VPCs (e.g., `10.0.0.0/16` for VPC-A and `10.1.0.0/16` for VPC-B) to prevent IP conflicts.

-   **Subnet**: A sub-division of a VPC. You will create both **public subnets** (with a route to an Internet Gateway) and **private subnets** (without a direct route to the internet) within each of your VPCs.

-   **VPC Peering Connection**: A networking connection between two VPCs that enables you to route traffic between them using private IPv4 or IPv6 addresses. Instances in either VPC can communicate with each other as if they are within the same network. This connection is not a gateway or a VPN connection and does not rely on a separate piece of physical hardware.

-   **Route Table**: A set of rules, called routes, that determine where network traffic is directed. A key step in this task is to update the route tables in each VPC to add a route that directs traffic destined for the other VPC's CIDR block to the VPC peering connection.

## Deliverables

To complete this week's assignment, you must provide screenshots that document your entire multi-VPC setup:

1.  A screenshot showing your **two created VPCs** with their distinct, non-overlapping CIDR blocks.
2.  Screenshots of the **public and private subnets** created within each of the two VPCs.
3.  A screenshot of the **VPC Peering Connection** in the "active" state.
4.  Screenshots of the **route tables** for a subnet in each VPC, clearly showing the added route that points to the peering connection for the other VPC's CIDR range.

## Getting Started

1.  Navigate to the **VPC Dashboard** in the AWS Management Console.
2.  Create your first VPC (e.g., `VPC-A`) with a specific CIDR block (e.g., `10.0.0.0/16`).
3.  Create public and private subnets within `VPC-A`.
4.  Create your second VPC (e.g., `VPC-B`) with a non-overlapping CIDR block (e.g., `10.1.0.0/16`).
5.  Create public and private subnets within `VPC-B`.
6.  Create a VPC Peering Connection between `VPC-A` and `VPC-B`.
7.  Accept the peering connection request.
8.  Update the route tables associated with your subnets in both VPCs to add routes for the peered VPC's CIDR, pointing to the peering connection ID.
9.  Capture the required screenshots for submission.