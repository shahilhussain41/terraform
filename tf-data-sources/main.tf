terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "5.94.0"
    }

    # Closing the aws_instance block
  }
}


provider "aws" {
  region = "us-east-1"
}

data "aws_ami" "name" {
  most_recent = true
  owners      = ["amazon"] # Amazon's account ID
}


output "aws_ami_" {
  value       = data.aws_ami.name.id # Outputs the AMI ID
  description = "The ID of the most recent Amazon Linux 2 AMI"
}

#security group
data "aws_security_group" "name" {
  tags = {
    Name = "nginx-sg" # Tag to name the security group
  }
}

output "aws_security_group_" {
  value       = data.aws_security_group.name.id # Outputs the security group ID
  description = "The ID of the security group"
}

#vpc id
data "aws_vpc" "name" {
  tags = {
    Name = "myVPC003"
  }
}

output "aws_vpc_" {
  value       = data.aws_vpc.name.id # Outputs the VPC ID
  description = "The ID of the VPC"
  
}

#availability zone
data "aws_availability_zones" "names" {
  state = "available" # Specifies the state of the availability zones
}

output "names" {
  value       = data.aws_availability_zones.names.names # Outputs the names of the availability zones
  description = "The names of the availability zones"
  
}

#to get teh accound id
data "aws_caller_identity" "current" {}

output "aws_caller_identity_" {
  value       = data.aws_caller_identity.current.account_id # Outputs the AWS account ID
  description = "The AWS account ID"
  
}

#to get the region
data "aws_region" "current" {}

output "name" {
  value       = data.aws_region.current.name # Outputs the current AWS region
  description = "The name of the current AWS region"
  
}

#subnet id
data "aws_subnet" "name" {
  tags = {
    Name = "mySubnet003"
  }
}

resource "aws_instance" "myserver" {
  # AWS provider configuration
  ami           = data.aws_ami.name.id # Amazon Linux 2 AMI ID
  instance_type = "t2.micro"           # Specifies the instance type (e.g., t2.micro)
  subnet_id = [data.aws_subnet.name.id] # Specifies the subnet ID
  availability_zone = data.aws_availability_zones.names.names[0] # Specifies the availability zone
  security_groups = [data.aws_security_group.name.id] # Specifies the security group ID
  vpc_security_group_ids = [data.aws_security_group.name.id] # Specifies the VPC security group ID
  tags = {
    Name = "06sampleserve02ubuntu" # Tag to name the EC2 instance
  }
}
