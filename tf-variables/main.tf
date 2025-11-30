terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "5.93.0" # Specifies the AWS provider version
    }
    random = {
      source  = "hashicorp/random"
      version = "3.7.1" # Specifies the Random provider version
    }
  }
}

provider "aws" {
  # AWS provider configuration
  region = "us-east-1" # AWS region where resources will be created
}

resource "aws_instance" "myserver" {
  ami           = "ami-084568db4383264d4" # Amazon Linux 2 AMI ID
  instance_type = "var.aws_instance_type" # Specifies the instance type (e.g., t2.micro)

  root_block_device {
    delete_on_termination = true                 # Specifies whether to delete the root block device on termination
    volume_size           = var.root_volume_size # Size of the root block device in GiB
    volume_type           = var.root_volume_type # Type of the volume (e.g., gp2 for General Purpose SSD)

  }

}



