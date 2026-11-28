FROM jenkins/jenkins:lts-jdk21

USER root

RUN apt-get update && \
    apt-get install -y curl unzip git && \
    curl -fsSLo /tmp/terraform.zip \
    https://releases.hashicorp.com/terraform/1.17.2/terraform_1.17.2_linux_amd64.zip && \
    unzip /tmp/terraform.zip -d /usr/local/bin/ && \
    rm /tmp/terraform.zip && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

USER jenkins
