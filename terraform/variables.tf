
variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "ap-southeast-2"
}

variable "bucket_name" {
  description = "Globally unique S3 bucket name - to be verified before deployment"
  type        = string
  default     = "replace-with-unique-bucket-name"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}
