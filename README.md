# Terraform + Jenkins CI/CD Pipeline on AWS

## Project Overview

This project demonstrates Infrastructure as Code (IaC) using Terraform and Continuous Integration/Continuous Deployment (CI/CD) using Jenkins.

The pipeline automatically retrieves Terraform configuration files from GitHub, initializes Terraform, validates the configuration, generates an execution plan, requests manual approval, and deploys an EC2 instance on AWS.

## Architecture

```text
       Developer
           |
           | Git Push
           v
        GitHub
           |
           | Webhook
           v
        Jenkins
           |
           v
    Terraform Init
           |
           v
   Terraform Validate
           |
           v
    Terraform Plan
           |
           v
    Manual Approval
           |
           v
    Terraform Apply
           |
           v
       AWS Cloud
           |
           v
      EC2 Instance
```

## Technologies Used

- **Cloud Platform:** Amazon Web Services (AWS)
- **Infrastructure as Code:** Terraform
- **CI/CD Tool:** Jenkins
- **Version Control:** Git and GitHub
- **Operating System:** Ubuntu Linux
- **AWS Services:** EC2, S3, IAM
- **Scripting:** Groovy, Bash
- **Terraform Backend:** Amazon S3 with state locking

## Project Features

- Automated CI/CD pipeline using Jenkins.
- GitHub integration for source code management.
- GitHub webhook for triggering Jenkins builds.
- Infrastructure provisioning using Terraform.
- Terraform initialization and validation.
- Automated Terraform execution plan.
- Manual approval before infrastructure deployment.
- AWS credentials securely managed through Jenkins Credentials.
- Remote Terraform state storage using Amazon S3.
- Terraform outputs for EC2 instance ID and public IP.

## Project Structure

```text
terraform-jenkins-project/
│
├── provider.tf
├── backend.tf
├── variables.tf
├── main.tf
├── outputs.tf
├── Jenkinsfile
├── .gitignore
└── README.md
```

## Terraform Configuration

### 1. Provider Configuration

The AWS provider is configured to deploy infrastructure in the Mumbai region (`ap-south-1`).

### 2. Backend Configuration

Terraform state is stored remotely in an Amazon S3 bucket.

- Bucket: `terra123321`
- State file: `jenkins/terraform.tfstate`
- Region: `ap-south-1`
- Encryption: Enabled
- State locking: Enabled using S3 lockfile

**Note:** Create the S3 bucket before running Terraform initialization.

### 3. EC2 Instance

Terraform provisions an EC2 instance with the following configuration:

| Configuration | Value |
|---|---|
| Resource | AWS EC2 |
| Region | ap-south-1 |
| Instance type | Configurable through Terraform variable |
| AMI | Configurable through Terraform variable |
| Name | Jenkins-Terraform-EC2 |
| Environment | Dev |
| ManagedBy | Terraform |

## Jenkins Pipeline Stages

| Stage | Description |
|---|---|
| Checkout | Retrieves source code from GitHub |
| Terraform Init | Initializes Terraform and S3 backend |
| Terraform Validate | Checks Terraform configuration |
| Terraform Plan | Creates an infrastructure execution plan |
| Manual Approval | Waits for deployment approval |
| Terraform Apply | Provisions EC2 infrastructure on AWS |

## Setup and Execution

### Step 1: Clone the Repository

```bash
git clone https://github.com/imdmdx/terraform-jenkins-project.git

cd terraform-jenkins-project
```

### Step 2: Configure AWS Credentials

Create an IAM user or suitable IAM role with the required permissions.

For Jenkins, configure AWS credentials under:

```text
Manage Jenkins
    → Credentials
    → System
    → Global credentials
    → Add Credentials
```

Use the credential ID:

```text
aws-credentials
```

Do not hardcode AWS access keys in Terraform files or the Jenkinsfile.

### Step 3: Configure Terraform

Update the AMI ID and instance type according to your AWS region and account eligibility.

### Step 4: Configure Jenkins

1. Install Jenkins and Terraform on the Jenkins build agent.
2. Install the required Git and Pipeline plugins.
3. Create a new Pipeline job.
4. Configure the GitHub repository.
5. Configure the Jenkinsfile.
6. Enable GitHub webhook triggering.

### Step 5: Configure GitHub Webhook

Navigate to:

```text
GitHub Repository
    → Settings
    → Webhooks
    → Add Webhook
```

Payload URL:

```text
http://YOUR_JENKINS_PUBLIC_IP:8080/github-webhook/
```

Content type:

```text
application/json
```

Select **Just the push event**.

Use HTTPS and secure access controls for a production webhook endpoint.

### Step 6: Execute the Pipeline

Push your changes to GitHub:

```bash
git add .
git commit -m "Update Terraform configuration"
git push origin main
```

Jenkins can then trigger the pipeline through the configured webhook.

Review the Terraform plan and approve the deployment when prompted.

## Terraform Outputs

After successful deployment, Terraform displays:

- EC2 instance ID
- EC2 public IP address

These outputs are defined in `outputs.tf`.

## Security Best Practices

- Store AWS credentials in Jenkins Credentials.
- Never commit access keys or secret keys to GitHub.
- Use IAM least-privilege permissions.
- Protect the Jenkins dashboard with authentication and HTTPS.
- Restrict inbound EC2 security group rules.
- Enable S3 bucket versioning and encryption.
- Avoid exposing Terraform state files publicly.
- Review the Terraform plan before approving deployment.

## Learning Outcomes

Through this project, I practiced:

- Infrastructure as Code using Terraform.
- AWS EC2
