# Cloud Infrastructure Automation
# Cloud Infrastructure Automation on AWS

An end-to-end AWS infrastructure automation project using **Terraform, Jenkins, GitHub, Docker, and AWS Systems Manager (SSM)**.

The project demonstrates Infrastructure as Code (IaC), automated security and quality checks, controlled infrastructure deployment, remote instance access, and automated cleanup.

## Architecture

```text
Developer
    |
    v
GitHub Repository
    |
    v
Jenkins Pipeline (Docker)
    |
    +-- Terraform Format Check
    +-- Terraform Init & Validate
    +-- TFLint
    +-- Checkov Security Scan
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
AWS Infrastructure
    |
    +-- VPC
    +-- Public & Private Subnets
    +-- Internet Gateway
    +-- Route Tables
    +-- Security Groups
    +-- IAM Role & Instance Profile
    +-- EC2 (Amazon Linux 2023)
    |
    v
AWS Systems Manager
    |
    v
Secure EC2 Session
    |
    v
Terraform Destroy
```

## Technology Stack

| Technology | Purpose |
|---|---|
| AWS | Cloud infrastructure |
| Terraform | Infrastructure as Code |
| Jenkins | CI/CD automation |
| Docker | Jenkins runtime environment |
| GitHub | Source code management |
| TFLint | Terraform linting |
| Checkov | Infrastructure security scanning |
| AWS Systems Manager | Secure EC2 access |
| AWS CLI | AWS resource verification |

## AWS Infrastructure

The Terraform configuration provisions:

- Custom VPC with CIDR `10.0.0.0/16`
- Public subnet: `10.0.1.0/24`
- Private subnet: `10.0.2.0/24`
- Internet Gateway
- Public and private route tables
- Application security group
- Default security group configuration
- IAM role with `AmazonSSMManagedInstanceCore`
- EC2 instance profile
- Amazon Linux 2023 EC2 instance (`t3.micro`)
- Encrypted 8 GB gp3 root EBS volume

### Security Configuration

- SSH inbound access disabled.
- No inbound security group rules configured.
- EC2 instance access through AWS Systems Manager Session Manager.
- IMDSv2 enforced.
- Encrypted EBS root volume.
- HTTPS outbound traffic allowed for the application security group.

## Jenkins CI/CD Pipeline

The Jenkins pipeline supports three operations through the `TERRAFORM_ACTION` parameter.

| Stage | Description |
|---|---|
| PLAN | Run validation and generate Terraform plan |
| APPLY | Generate plan, request approval, provision infrastructure |
| DESTROY | Request approval and remove Terraform-managed infrastructure |

### Pipeline Quality Gates

1. Terraform version check
2. Terraform formatting validation
3. Terraform initialization
4. Terraform validation
5. TFLint
6. Checkov security scan
7. Terraform plan
8. Manual deployment approval
9. Terraform apply
10. Terraform destroy

## Security Scanning

Checkov was integrated into Jenkins to scan Terraform configuration.

**Observed result during project execution:**
- 26 passed checks
- 0 failed checks

Selected checks were excluded through `.checkov.yml` for documented project-specific trade-offs, including public IP connectivity, detailed monitoring, and VPC Flow Logs. These exclusions should be reviewed before production use.

## Deployment and Verification

The project was deployed successfully in AWS Asia Pacific (Sydney):

`ap-southeast-2`

The EC2 instance was configured with:
- Instance type: `t3.micro`
- Operating system: Amazon Linux 2023
- Systems Manager access enabled

### SSM Verification

Connected to the EC2 instance using:

```bash
aws ssm start-session \
  --target <INSTANCE_ID> \
  --region ap-southeast-2
```

Verified the Linux environment:

```bash
whoami
hostname
cat /etc/os-release
```

Verified the instance's assumed IAM role:

```bash
aws sts get-caller-identity
```

The returned identity confirmed that the EC2 instance successfully assumed its dedicated IAM role:

`cloud-automation-ec2-ssm-role`

## Cleanup and Cost Management

After deployment and connectivity verification, the Jenkins DESTROY operation was executed.

**Observed cleanup result:**
- 14 resources destroyed successfully.
- EC2 instance state verified as `terminated`.
- VPC deletion verified using AWS CLI.

The infrastructure was removed after testing to avoid unnecessary ongoing resource charges.

## Key Learnings

- Implementing AWS infrastructure using Terraform.
- Integrating Terraform workflows with Jenkins.
- Automating infrastructure validation and security scanning.
- Implementing approval-based deployment workflows.
- Configuring EC2 IAM roles and instance profiles.
- Accessing EC2 securely through AWS Systems Manager.
- Managing infrastructure lifecycle through Terraform Apply and Destroy.
- Verifying AWS resource creation and deletion using AWS CLI.

## Repository Structure

```text
cloud-infrastructure-automation/
│
├── Jenkinsfile
├── docker-compose.yml
├── jenkins/
│   └── Dockerfile
│
├── terraform/
│   ├── versions.tf
│   ├── provider.tf
│   ├── variables.tf
│   ├── main.tf
│   ├── network.tf
│   ├── security.tf
│   ├── iam.tf
│   ├── compute.tf
│   ├── outputs.tf
│   ├── .tflint.hcl
│   └── .checkov.yml
│
└── README.md
```

## Important Notes

- AWS credentials and session information are not committed to GitHub.
- Terraform state and plan files are excluded from version control.
- The project uses local Terraform state in the persistent Jenkins workspace; this is suitable for the demonstration but should be replaced with a secured remote backend for collaborative or production use.
- Review IAM permissions, security policies, network access, and cost implications before deploying in another AWS account.
- This project was tested through an actual AWS deployment and subsequent cleanup.

---

**Project Status: Successfully Deployed, Verified, and Destroyed.**

## Project Execution Evidence

### GitHub Repository
![GitHub Repository](screenshots/github-repository.png)

### Jenkins Pipeline
![Jenkins Pipeline](screenshots/jenkins-pipeline.png)

### Checkov Security Scan
![Checkov Scan](screenshots/checkov-scan.png)

### AWS SSM Session
![SSM Session](screenshots/ssm-session.png)

### Terraform Destroy
![Terraform Destroy](screenshots/terraform-destroy.png)