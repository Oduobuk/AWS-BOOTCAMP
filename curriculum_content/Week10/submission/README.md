# Week 10 Submission: S3 Event Triggering Lambda

## Task Objective
The objective was to set up an automated AWS workflow where an Amazon S3 event triggers an AWS Lambda function. Specifically, when a new file is uploaded to an S3 bucket, the Lambda function should execute and perform an action, such as logging the file name to CloudWatch Logs or sending a confirmation email via Amazon SES.

## Solution Details (Inferred from Task Description)

### Steps Taken:
1.  **S3 Bucket Creation:** An Amazon S3 bucket was created to serve as the source for the event trigger.
2.  **Lambda Function Creation:** An AWS Lambda function was created.
    *   The Lambda function's code was written (e.g., in Python) to process the S3 event. This code would typically extract information about the uploaded file (like its name and key) from the event payload.
    *   The function was configured to either:
        *   Log the file name and other relevant details to Amazon CloudWatch Logs.
        *   Or, send an email using Amazon SES to a verified recipient, confirming the file upload and including details about the file.
    *   An appropriate IAM role was attached to the Lambda function, granting it necessary permissions (e.g., `s3:GetObject` for reading from S3, `logs:CreateLogGroup`, `logs:CreateLogStream`, `logs:PutLogEvents` for CloudWatch, `ses:SendEmail` for SES).
3.  **S3 Event Trigger Configuration:** An event notification was configured on the S3 bucket.
    *   The event type was set to `s3:ObjectCreated:*` (or a more specific event like `s3:ObjectCreated:Put`) to trigger the Lambda function whenever a new object is uploaded.
    *   The target for this event was specified as the newly created Lambda function.
4.  **Workflow Verification:**
    *   A test file was uploaded to the S3 bucket.
    *   The execution of the Lambda function was verified by checking:
        *   Amazon CloudWatch Logs for the function's output (if logging was implemented).
        *   The recipient's email inbox for a confirmation email (if SES was implemented).

## Deliverable
Screenshots of the S3 bucket showing the event trigger connected to Lambda, the Lambda function code or configuration settings, and evidence that the function worked (e.g., CloudWatch Logs output or an SES confirmation email).
(Original screenshot files would be located in this directory.)
