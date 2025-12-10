# Week 3: Launching a Secure Windows EC2 Instance

## Overview

In Week 3, we delve into the core of AWS compute services by launching a Windows Server 2019 EC2 instance. This week's task emphasizes the critical importance of network security by focusing on the proper configuration of Security Groups to control access. The primary goal is to launch a functional Windows server and ensure that Remote Desktop Protocol (RDP) access is securely restricted to a single, trusted IP address.

## Learning Objectives

-   Understand the fundamentals of Amazon EC2 and its role as a core compute service.
-   Learn how to launch a new EC2 instance, specifically a Windows Server.
-   Grasp the concept of Security Groups and their function as virtual firewalls.
-   Configure inbound security group rules to allow traffic on specific ports.
-   Understand the importance of restricting access to sensitive ports like RDP (3389).
-   Successfully connect to a Windows EC2 instance using a Remote Desktop client.

## Key Services & Concepts

### Services

-   **Amazon EC2 (Elastic Compute Cloud)**: A foundational AWS service that provides scalable virtual servers, known as instances. EC2 allows you to rent virtual computers on which to run your own computer applications, providing you with complete control over your computing resources.

-   **Security Groups**: A fundamental network security component in AWS that acts as a stateful virtual firewall for your EC2 instances. Security Groups control both inbound and outbound traffic at the instance level. You define rules that allow or deny traffic based on protocol, port, and source/destination IP address ranges.

### Concepts

-   **EC2 Instance**: A virtual server in the AWS cloud. For this task, we will be using an instance running the Windows Server 2019 operating system.

-   **Public Subnet**: A subnet within your Virtual Private Cloud (VPC) that has a route to an Internet Gateway. Instances launched in a public subnet can be assigned a public IP address, allowing them to be directly accessible from the internet.

-   **Public IP Address**: A globally unique IP address that is reachable from the internet. When you launch an instance in a public subnet and enable auto-assign public IP, EC2 assigns it a public IP address from Amazon's pool.

-   **RDP (Remote Desktop Protocol)**: A proprietary protocol from Microsoft that provides a graphical user interface to connect to another computer over a network. It is the standard way to administer Windows servers remotely.

-   **Port 3389**: The default TCP port that the RDP service listens on. To connect to a Windows instance via RDP, you must create a security group rule that allows inbound traffic on this port.

## Deliverables

To successfully complete this week's assignment, you need to provide three screenshots:

1.  A screenshot of the **running EC2 instance** in the AWS Management Console, showing its status and public IP address.
2.  A screenshot of the **inbound rules** for the security group associated with your instance, clearly showing that RDP (port 3389) access is restricted to a specific IP address (`/32` CIDR block).
3.  A screenshot of a **successful RDP connection** to your Windows EC2 instance, showing the Windows desktop.

## Getting Started

1.  Navigate to the **EC2 Dashboard** in the AWS Management Console.
2.  Launch a new EC2 instance, selecting the "Microsoft Windows Server 2019 Base" AMI.
3.  During the launch process, create a new security group.
4.  Configure the inbound rules for this security group to allow RDP traffic on port 3389, but **only** from your current public IP address. You can find your IP by searching "what is my IP" in a web browser.
5.  Launch the instance and wait for it to enter the "running" state.
6.  Retrieve the administrator password for your instance using the key pair you selected during launch.
7.  Connect to the instance using an RDP client (like Microsoft Remote Desktop) with the public IP, username (Administrator), and the retrieved password.
8.  Capture the required screenshots for submission.