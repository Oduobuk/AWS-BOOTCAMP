# Week 9: Serving a Static Website via CloudFront with a Custom Domain and SSL

## Overview

Week 9 is the final step in creating a professional, production-ready static website on AWS. Building directly on the architecture from Week 8, this task involves replacing the default CloudFront URL with a custom, user-friendly domain name (e.g., `www.your-awesome-site.com`) and securing it with a free SSL/TLS certificate from AWS Certificate Manager (ACM). This involves a seamless integration of Amazon Route 53 for DNS management, ACM for certificate provisioning, and CloudFront for content delivery.

## Learning Objectives

-   Understand the end-to-end process of linking a custom domain to an AWS-hosted resource.
-   Learn how to use Amazon Route 53 to manage the DNS for a custom domain.
-   Gain experience with AWS Certificate Manager (ACM) to request and validate a public SSL/TLS certificate.
-   Understand the DNS validation process for proving domain ownership to a certificate authority.
-   Learn how to configure a CloudFront distribution to use a custom domain and its associated SSL certificate.
-   Create an Alias record in Route 53 to point a custom domain to a CloudFront distribution.

## Key Services & Concepts

### Services

-   **Amazon S3 (Simple Storage Service)**: Continues to serve as the origin for our static website content.
-   **Amazon CloudFront**: The CDN that delivers our content. In this week, we update its configuration to associate it with our custom domain and SSL certificate.
-   **Amazon Route 53**: A highly available and scalable cloud Domain Name System (DNS) web service. We will use it to create a **Hosted Zone** for our domain and manage its DNS records.
-   **AWS Certificate Manager (ACM)**: A service that handles the complexity of creating, storing, and renewing public SSL/TLS certificates. We will use ACM to provision a free certificate for our custom domain.

### Concepts

-   **Custom Domain**: A personalized, branded domain name that you register and own. Using a custom domain is essential for a professional web presence.
-   **SSL/TLS Certificate**: A digital certificate that enables encrypted communication (HTTPS) between a user's browser and your website. It verifies your website's identity and protects user data.
-   **HTTPS (Hypertext Transfer Protocol Secure)**: The secure, encrypted version of HTTP. Using HTTPS is a standard practice for all modern websites to ensure security and build user trust.
-   **Hosted Zone**: A container in Route 53 that holds the DNS records for a specific domain. When you create a hosted zone, Route 53 assigns it a unique set of four **Nameservers**.
-   **Nameservers**: The servers that your domain registrar needs to point to in order to delegate DNS management to Route 53. You must update the nameserver records at your domain registrar (e.g., GoDaddy, Namecheap) to point to the ones provided by your Route 53 hosted zone.
-   **DNS Validation**: The process by which ACM verifies that you own the domain for which you are requesting a certificate. ACM provides a unique CNAME record that you must add to your domain's DNS settings (in Route 53). ACM automatically checks for the presence of this record to complete the validation.

## Deliverables

To successfully complete this week's assignment, you must provide four screenshots that demonstrate the entire configuration:

1.  A screenshot of your **Route 53 Hosted Zone** details, showing the nameservers assigned by AWS.
2.  A screenshot from **AWS Certificate Manager (ACM)** showing your SSL certificate with a "Validated" status.
3.  A screenshot of your **CloudFront distribution's settings**, clearly showing the custom domain name listed under "Alternate domain name (CNAME)".
4.  A final screenshot of your **live website**, successfully loaded in a web browser using your custom domain with a secure `https://` connection.

## Getting Started

1.  **Register a Domain**:
    -   If you don't have one, register a domain name from any domain registrar (e.g., Amazon Route 53, GoDaddy, Namecheap, Freenom).
2.  **Create a Hosted Zone in Route 53**:
    -   Navigate to the **Route 53** service.
    -   Create a new public hosted zone for your custom domain.
    -   Note the four nameservers assigned by Route 53.
3.  **Update Nameservers**:
    -   Go to your domain registrar's management console and update the nameserver records for your domain to the four values provided by Route 53. (Note: This delegation can take some time to propagate across the internet).
4.  **Request an SSL Certificate**:
    -   Navigate to **AWS Certificate Manager (ACM)**. **Important: Make sure you are in the `us-east-1` (N. Virginia) region, as this is a requirement for certificates used with CloudFront.**
    -   Request a new public certificate for your domain name (e.g., `your-domain.com` and `*.your-domain.com`).
    -   Choose "DNS validation". ACM will provide a CNAME record to add to your DNS configuration.
    -   Go back to Route 53 and add the provided CNAME record to your hosted zone.
    -   Wait for the certificate status to change from "Pending validation" to "Issued".
5.  **Update CloudFront Distribution**:
    -   Go to your CloudFront distribution from Week 8.
    -   Edit the distribution settings.
    -   Add your custom domain to the "Alternate domain name (CNAME)" field.
    -   Select the custom SSL certificate you just created.
6.  **Create Route 53 Alias Record**:
    -   Go back to your hosted zone in Route 53.
    -   Create a new "A" record.
    -   Enable the "Alias" option.
    -   For the alias target, choose "Alias to CloudFront distribution" and select your distribution from the list.
7.  **Verify and Submit**:
    -   Wait for the CloudFront distribution to finish deploying its changes.
    -   Access your website via your custom domain (e.g., `https://www.your-domain.com`).
    -   Capture the required screenshots for submission.