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
variable "ecr_repository_name" {
  description = "Name of the ECR repository for the lab image"
  type        = string
  default     = "lab03-fargate"
}
resource "aws_ecr_repository" "lab" {
  name                 = var.ecr_repository_name
  force_delete         = true
  image_tag_mutability = "IMMUTABLE"
}
output "repository_url" {
  value = aws_ecr_repository.lab.repository_url
}
