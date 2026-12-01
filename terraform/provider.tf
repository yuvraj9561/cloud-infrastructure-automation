provider "aws" {
  region  = var.aws_region
  profile = "terraform"

  shared_config_files = [
    "/var/jenkins_home/.aws/config"
  ]
}