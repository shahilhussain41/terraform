# For creating the EC2 instance in AWS using Terraform
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws" # Specifies the AWS provider source
      version = "5.93.0"        # Specifies the version of the AWS provider
    }
  }
}

provider "aws" {
  # AWS provider configuration
  region = var.region # Specifies the AWS region to deploy resources
}

resource "aws_instance" "myserver" {
  ami           = "ami-084568db4383264d4" # Amazon Linux 2 AMI ID
  instance_type = "t2.micro"              # Specifies the instance type (e.g., t2.micro)
  tags = {
    Name = "01sampleserve02ubuntu" # Tag to name the EC2 instance
  }
}
