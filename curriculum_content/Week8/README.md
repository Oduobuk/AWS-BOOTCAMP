# Week 8: Hosting a Static Website with Amazon S3 and CloudFront

## Overview

Week 8 introduces a powerful and cost-effective pattern for web hosting: serving a static website using Amazon S3 and accelerating it with Amazon CloudFront. This task involves configuring an S3 bucket to act as a web server for static content (HTML, CSS, JavaScript, images) and then setting up a CloudFront distribution to cache and deliver this content globally. This architecture is highly scalable, secure, and performant, making it a standard for modern static web applications.

## Learning Objectives

-   Understand how to use Amazon S3 for more than just object storage by enabling its static website hosting feature.
-   Learn to configure an S3 bucket for public access using a bucket policy.
-   Grasp the fundamentals of Content Delivery Networks (CDNs) and the role of Amazon CloudFront.
-   Create and configure a CloudFront distribution to serve content from an S3 origin.
-   Understand how CloudFront improves website performance through global caching and reduces latency.
-   Learn the principles of secure content delivery by enforcing HTTPS.

## Key Services & Concepts

### Services

-   **Amazon S3 (Simple Storage Service)**: A highly durable and scalable object storage service. For this task, we will use it as the origin and storage backend for our website's files.
-   **Amazon CloudFront**: A global Content Delivery Network (CDN) that caches content in edge locations around the world. When a user requests content, CloudFront delivers it from the edge location that provides the lowest latency, resulting in a faster experience for the user.

### Concepts

-   **Static Website Hosting**: A feature in Amazon S3 that allows you to serve static content directly from an S3 bucket. When enabled, S3 provides a website endpoint that can be used to access the content.
-   **S3 Bucket**: The fundamental container in S3 where you store your website's files (e.g., `index.html`, `styles.css`).
-   **Public Access & Bucket Policy**: To make a website public, you must grant read access to everyone on the internet. This is typically achieved by attaching a JSON-based **Bucket Policy** to the S3 bucket that explicitly allows the `s3:GetObject` action for anonymous users.
-   **CloudFront Distribution**: The core configuration in CloudFront. It defines how CloudFront delivers your content. Key settings include the origin, caching behavior, and security policies.
-   **Origin**: The source of the files that the CDN distributes. In this architecture, our S3 bucket is the origin for the CloudFront distribution.
-   **Secure Content Delivery**: The practice of delivering web content over an encrypted HTTPS connection. CloudFront distributions provide a default SSL/TLS certificate and can be configured to redirect all HTTP traffic to HTTPS, ensuring that data is encrypted in transit between the user and the CloudFront edge location.

## Deliverables

To successfully complete this week's assignment, you need to provide the following screenshots:

1.  A screenshot of your **S3 bucket's properties**, showing that **Static website hosting** is enabled.
2.  A screenshot of the **Bucket Policy** attached to your S3 bucket, showing the JSON that grants public read access.
3.  A screenshot of your **CloudFront distribution's settings** in the AWS console, showing its status as "Deployed" and the origin pointing to your S3 bucket.
4.  A screenshot of your **live static website**, successfully loaded in a web browser using the CloudFront distribution's domain name (e.g., `d12345.cloudfront.net`).

## Getting Started

1.  **Prepare Your Website**:
    -   Create a simple `index.html` file and optionally a `styles.css` and an `error.html` file.
2.  **Configure S3 Bucket**:
    -   Create a new S3 bucket with a globally unique name.
    -   In the bucket's **Properties** tab, enable **Static website hosting**. Specify your `index.html` and `error.html` documents.
    -   In the **Permissions** tab, disable "Block all public access" and attach a bucket policy that allows public `s3:GetObject` access.
    -   Upload your website files to the bucket.
    -   Verify that you can access your website using the S3 website endpoint.
3.  **Create a CloudFront Distribution**:
    -   Navigate to the **CloudFront** service.
    -   Create a new distribution.
    -   For the **Origin domain**, select your S3 bucket from the dropdown list. **Do not use the S3 website endpoint here.**
    -   For **Viewer protocol policy**, it's best practice to select "Redirect HTTP to HTTPS".
    -   Accept the default caching settings and create the distribution.
4.  **Verify and Submit**:
    -   Wait for the distribution's status to change from "InProgress" to "Deployed" (this can take several minutes).
    -   Access your website using the CloudFront distribution's domain name (e.g., `https://d12345.cloudfront.net`).
    -   Capture the required screenshots for submission.