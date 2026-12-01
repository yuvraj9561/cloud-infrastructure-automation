
FROM jenkins/jenkins:lts-jdk21

USER root

# Install system dependencies
RUN apt-get update && \
    apt-get install -y curl unzip git python3 python3-venv && \
    \
    # Install AWS CLI v2
    curl -fsSLo /tmp/awscliv2.zip \
    https://awscli.amazonaws.com/awscli-exe-linux-x86_64-2.42.5.zip && \
    unzip /tmp/awscliv2.zip -d /tmp && \
    /tmp/aws/install && \
    rm -rf /tmp/aws /tmp/awscliv2.zip && \
    aws --version && \
    \
    # Install Terraform
    curl -fsSLo /tmp/terraform.zip \
    https://releases.hashicorp.com/terraform/1.17.2/terraform_1.17.2_linux_amd64.zip && \
    unzip /tmp/terraform.zip -d /usr/local/bin/ && \
    rm /tmp/terraform.zip && \
    \
    # Install TFLint
    curl -fsSLo /tmp/tflint.zip \
    https://github.com/terraform-linters/tflint/releases/download/v0.64.0/tflint_linux_amd64.zip && \
    unzip /tmp/tflint.zip -d /usr/local/bin/ && \
    rm /tmp/tflint.zip && \
    \
    # Install Checkov in an isolated Python environment
    python3 -m venv /opt/checkov-venv && \
    /opt/checkov-venv/bin/pip install --no-cache-dir checkov && \
    ln -s /opt/checkov-venv/bin/checkov /usr/local/bin/checkov && \
    \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

USER jenkins
