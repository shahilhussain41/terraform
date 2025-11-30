#For creating the ec2 instance in AWS using terraform
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "5.93.0"
    }
  }
  backend "s3" {
    bucket = "demo-bucket-626fed490cad2b64" # Replace with your S3 bucket name
    key = "bakend.tfstate" # The path to the state file in the bucket
    region = "us-east-1" # The AWS region where the bucket is located
    
  }
}

provider "aws" {
  # Configuration options
  region = "us-east-1" # You can change this to your desired region
}

resource "aws_instance" "myserver" {      #its use for thr giving the server name 
  ami           = "ami-084568db4383264d4" # Amazon Linux 2 AMI
  instance_type = "t2.micro"              #basically we are giveing the instance type
  tags = {
    Name = "01sampleserve02ubuntu" #name of the server
  }
}
