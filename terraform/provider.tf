terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }

  # Production remote state backend (encrypted at rest with S3 native state locking).
  # Create a dedicated versioned & encrypted S3 bucket first, uncomment below, and run `terraform init -migrate-state`.
  #
  # backend "s3" {
  #   bucket       = "your-terraform-state-bucket"
  #   key          = "aws-datasync/terraform.tfstate"
  #   region       = "ap-south-1"
  #   encrypt      = true
  #   use_lockfile = true
  # }
}

# Configure the AWS Provider
provider "aws" {
  region = var.region
}
