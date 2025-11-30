terraform {
    required_providers {
        aws = {
            source  = "hashicorp/aws"
            version = "5.93.0" # Specify the AWS provider version
        }
        random = {
            source  = "hashicorp/random"
            version = "3.7.1" # Specify the Random provider version
        }
    }
}

provider "aws" {
    # AWS provider configuration
    region = "us-east-1" # Specify the AWS region
}

# Generate a random ID to ensure unique bucket names
resource "random_id" "rand_id" {
    byte_length = 8 # Length of the random ID in bytes
}

# Create an S3 bucket with a unique name
resource "aws_s3_bucket" "my-web-app-bucket" {
    bucket = "my-web-app-bucket-${random_id.rand_id.hex}" # Unique bucket name using random ID
}

# Configure public access settings for the S3 bucket
resource "aws_s3_bucket_public_access_block" "my-web-app-bucket-public-access-block" {
    bucket = aws_s3_bucket.my-web-app-bucket.id

    block_public_acls       = false # Allow public ACLs
    block_public_policy     = false # Allow public bucket policies
    ignore_public_acls      = false # Do not ignore public ACLs
    restrict_public_buckets = false # Do not restrict public buckets
}

# Define a bucket policy to allow public read access to objects
resource "aws_s3_bucket_policy" "mywebapp_bucket_policy" {
    bucket = aws_s3_bucket.my-web-app-bucket.id
    policy = jsonencode(
        {
            Version = "2012-10-17", # Policy version
            Statement = [
                {
                    Sid       = "PublicReadGetObject", # Statement ID
                    Effect    = "Allow", # Allow access
                    Principal = "*", # Allow access to everyone
                    Action    = "s3:GetObject", # Allow GetObject action
                    Resource  = "arn:aws:s3:::${aws_s3_bucket.my-web-app-bucket.id}/*", # Apply to all objects in the bucket
                }
            ]
        }
    )
}

# Configure the S3 bucket as a static website
resource "aws_s3_bucket_website_configuration" "mywebapp" {
    bucket = aws_s3_bucket.my-web-app-bucket.id

    index_document {
        suffix = "index.html" # Specify the index document
    }
}

# Upload the index.html file to the S3 bucket
resource "aws_s3_object" "index_html" {
    bucket       = aws_s3_bucket.my-web-app-bucket.bucket # Reference to the S3 bucket
    source       = "./index.html"                         # Path to the local file
    key          = "index.html"                           # Key (name) of the file in the bucket
    content_type = "text/html"                            # MIME type of the file
}

# Upload the styles.css file to the S3 bucket
resource "aws_s3_object" "styles_css" {
    bucket       = aws_s3_bucket.my-web-app-bucket.bucket # Reference to the S3 bucket
    source       = "./styles.css"                         # Path to the local file
    key          = "styles.css"                           # Key (name) of the file in the bucket
    content_type = "text/css"                             # MIME type of the file
}

# Output the website endpoint URL
output "name" {
    value = aws_s3_bucket_website_configuration.mywebapp.website_endpoint # Website endpoint URL
}
