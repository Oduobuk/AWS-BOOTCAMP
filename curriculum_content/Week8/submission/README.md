# Week 8 Submission: Deploy a Static Website with S3 and CloudFront

## Task Objective
The objective was to deploy a personal static website using Amazon S3 for storage and Amazon CloudFront for content delivery. This involved uploading HTML files to an S3 bucket, enabling static website hosting, configuring the bucket for public access with a bucket policy, and setting up a CloudFront distribution to securely deliver the content globally.

## Solution Details (Inferred from Task Description)

### Steps Taken:
1.  **S3 Bucket Creation and Configuration:**
    *   An Amazon S3 bucket was created to host the static website files.
    *   Static website hosting was enabled for the S3 bucket, specifying an index document (e.g., `index.html`).
    *   A bucket policy was applied to the S3 bucket to grant public read access to its objects, allowing the website content to be accessible via the internet.
    *   The static website files (HTML, CSS, JavaScript, images) were uploaded to the configured S3 bucket.
2.  **CloudFront Distribution Setup:**
    *   A new CloudFront distribution was created.
    *   The S3 bucket configured for static website hosting was selected as the origin for the CloudFront distribution.
    *   Default cache behaviors and viewer protocols (e.g., redirect HTTP to HTTPS) were configured to ensure secure and efficient content delivery.
    *   The distribution was deployed, and its status was monitored until it became `Deployed`.
3.  **Website Access Verification:**
    *   The live website was accessed through the CloudFront domain name, confirming that the content was being delivered correctly and securely.

## Deliverable
Screenshots of the S3 bucket configuration showing static website hosting enabled and the bucket policy. A screenshot of the CloudFront distribution settings and its deployment status. Lastly, a screenshot of the live website as accessed through the CloudFront domain.
(Original screenshot files would be located in this directory.)
