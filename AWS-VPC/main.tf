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
  region = "us-east-1" # Specifies the AWS region to deploy resources
}

# Create a VPC
resource "aws_vpc" "my-VPC001" {
  cidr_block = "10.0.0.0/16" # CIDR block for the VPC
  tags = {
    Name = "myVPC003" # Tag to name the VPC
  }
}

# Create a private subnet
resource "aws_subnet" "private-subnet" {
  cidr_block = "10.0.1.0/24"        # CIDR block for the private subnet
  vpc_id     = aws_vpc.my-VPC001.id # Reference to the VPC ID
  tags = {
    Name = "my-private-subnet" # Tag to name the private subnet
  }
}

# Create a public subnet
resource "aws_subnet" "public-subnet" {
  cidr_block = "10.0.2.0/24"        # CIDR block for the public subnet
  vpc_id     = aws_vpc.my-VPC001.id # Reference to the VPC ID
  tags = {
    Name = "my-public-subnet" # Tag to name the public subnet
  }
}

# Create an internet gateway
resource "aws_internet_gateway" "my-igw" {
  vpc_id = aws_vpc.my-VPC001.id # Reference to the VPC ID
  tags = {
    Name = "my-igw" # Tag to name the internet gateway
  }
}

# Create a route table
resource "aws_route_table" "my-rt" {
  vpc_id = aws_vpc.my-VPC001.id # Reference to the VPC ID
  route {
    cidr_block = "0.0.0.0/0"                    # Route for all traffic
    gateway_id = aws_internet_gateway.my-igw.id # Reference to the internet gateway ID
  }
}

# Associate the public subnet with the route table
resource "aws_route_table_association" "public-subnet-assoc" {
  subnet_id      = aws_subnet.public-subnet.id # Reference to the public subnet ID
  route_table_id = aws_route_table.my-rt.id    # Reference to the route table ID
}

# Create an EC2 instance
resource "aws_instance" "myserver" {
  ami           = "ami-084568db4383264d4"     # Amazon Linux 2 AMI ID
  instance_type = "t2.micro"                  # Specifies the instance type (e.g., t2.micro)
  subnet_id     = aws_subnet.public-subnet.id # Reference to the public subnet ID
  tags = {
    Name = "01sampleserve02ubuntu" # Tag to name the EC2 instance
  }
}
