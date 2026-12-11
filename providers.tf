terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }

  }
}
provider "aws" {
  region = var.region
  default_tags {
    tags = { Project = "AWS-03-ECS-Fargate", Purpose = "coursework" }
  }
}
variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}
output "region" {
  value = var.region
}
