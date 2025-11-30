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

resource "random_id" "rand_id" {
  byte_length = 8 # Generates a random ID with 8 bytes
}

resource "aws_s3_bucket" "demobucket" {
  bucket = "demo-bucket-${random_id.rand_id.hex}" # Creates an S3 bucket with a unique name using the random ID
}

resource "aws_s3_object" "bucketdata" {
  bucket = aws_s3_bucket.demobucket.bucket # References the S3 bucket created above
  source = "./myfile.txt"                  # Specifies the local file to upload
  key    = "mydata.txt"                    # Sets the name of the file in the S3 bucket
}

output "name" {
  value = random_id.rand_id.hex # Outputs the generated random ID
}

