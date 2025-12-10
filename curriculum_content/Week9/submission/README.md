# Week 9 Submission: CloudFront With Custom Domain and SSL

## Task Objective
The objective was to deploy a static website with a custom domain and secure it with an SSL certificate. This involved registering a domain, configuring AWS Route 53 to manage its DNS, setting up a CloudFront distribution (using an S3 bucket as origin), requesting and validating a free SSL certificate via AWS Certificate Manager (ACM) with DNS validation, and finally attaching this certificate to the CloudFront distribution to enable HTTPS access via the custom domain.

## Solution Details (Inferred from Task Description)

### Steps Taken:
1.  **Domain Registration:** A free domain was registered (e.g., from freenom.com).
2.  **Route 53 Hosted Zone Setup:** A hosted zone was created in Amazon Route 53 for the registered domain. The domain's nameservers were updated at the domain registrar to point to the Route 53 nameservers, delegating DNS management to AWS.
3.  **S3 Static Website (Prerequisite):** An S3 bucket was configured for static website hosting, serving as the origin for the CloudFront distribution (as completed in Week 8).
4.  **ACM Certificate Request and Validation:**
    *   A public SSL/TLS certificate was requested from AWS Certificate Manager (ACM) for the custom domain.
    *   DNS validation was chosen, and the CNAME record provided by ACM was added to the Route 53 hosted zone.
    *   The certificate status was monitored until it changed to `Issued`, indicating successful validation.
5.  **CloudFront Distribution Update:** The existing CloudFront distribution (from Week 8) was updated to:
    *   Associate the custom domain name.
    *   Attach the newly issued ACM SSL certificate.
    *   Configure viewer protocol policy to redirect HTTP to HTTPS.
6.  **HTTPS Verification:** The website was accessed via the custom domain using HTTPS (e.g., `https://yourcustomdomain.com`), confirming that the SSL certificate was correctly applied and the site was loading securely.

## Deliverable
Screenshots of the Route 53 hosted zone setup, the validated SSL certificate in ACM, the CloudFront distribution settings showing the custom domain and attached certificate, and the live website loading over HTTPS via the custom domain.
(Original screenshot files would be located in this directory.)
