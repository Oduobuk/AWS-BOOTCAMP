# Week 2: Centralized Access Management with AWS Identity Center

## Overview

This week focuses on AWS Identity Center (formerly AWS Single Sign-On), a crucial service for centrally managing access to multiple AWS accounts and business applications. The main task is to configure Identity Center, create a new user, and assign them specific, limited permissions using a permission set. This exercise is fundamental to understanding the principles of least privilege and centralized identity management in a cloud environment.

## Learning Objectives

-   Understand the purpose and benefits of AWS Identity Center.
-   Learn how to create and manage users within Identity Center.
-   Define and create permission sets to control access levels.
-   Understand the use of AWS managed policies for job functions.
-   Assign permission sets to users to grant them access to AWS accounts.

## Key Services & Concepts

### Services

-   **AWS Identity Center (formerly AWS SSO)**: A cloud service that helps you centrally manage workforce access to multiple AWS accounts and applications. It allows you to create and manage user identities or connect to your existing identity source, and then manage their access across all your AWS accounts.

### Concepts

-   **User**: A user in Identity Center represents an individual person or a workload that needs access to your AWS environment or applications. Each user has a unique identity and credentials.

-   **Permission Set**: A permission set is a collection of administrator-defined and AWS managed policies that grant specific permissions. You create a permission set to define the level of access a user has when they assume a role in an AWS account. For example, you can create a permission set for "Read-Only Access" or "Administrator Access".

-   **SecurityAudit Job Function Policy**: This is an AWS managed policy that provides read-only access to security-related services and logs. Assigning this policy is a common practice for creating auditor or security analyst roles, as it allows them to review security configurations and logs without being able to modify any resources, adhering to the principle of least privilege.

## Deliverables

To complete this week's task, you must provide a screenshot that captures the following elements in your AWS Identity Center console:

1.  The newly **created user**.
2.  The **permission set** you created (e.g., "SecurityAuditor").
3.  Evidence that the permission set has been **assigned to the user** for a specific AWS account.

## Getting Started

1.  Navigate to the **AWS Identity Center** service in the AWS Management Console.
2.  If you haven't already, enable Identity Center for your organization.
3.  Create a new user with a unique username and email address.
4.  Create a new permission set. For this task, you will use the AWS managed policy named `SecurityAudit`.
5.  Assign the newly created user to your AWS account with the permission set you just created.
6.  Take the required screenshot for your submission.