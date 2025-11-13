variable "environment" {
  description = "The environment for the deployment (e.g., dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "aws_region" {
  description = "The AWS region to deploy resources in"
  type        = string
  default     = "us-east-2"
}

variable "amazon_ami_owner_id" {
  description = "The owner ID of the Amazon AMI"
  type        = string
  default     = "099720109477" # Canonical's owner ID for Ubuntu AMIs
}

variable "aws_instance_type" {
  description = "The EC2 instance type"
  type        = string
  default     = "t3.micro"
}

