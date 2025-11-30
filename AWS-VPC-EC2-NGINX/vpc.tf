# Create a VPC
resource "aws_vpc" "my_vpc004" { # Fixed resource name to avoid invalid characters
  cidr_block = "10.0.0.0/16"     # CIDR block for the VPC
  tags = {
    Name = "myVPC004" # Tag to name the VPC
  }
}

# Create a private subnet
resource "aws_subnet" "private_subnet01" { # Fixed resource name to avoid invalid characters
  cidr_block = "10.0.1.0/24"               # CIDR block for the private subnet
  vpc_id     = aws_vpc.my_vpc004.id        # Corrected VPC reference to match the VPC resource name
  tags = {
    Name = "my-private-subnet01" # Tag to name the private subnet
  }
}

# Create a public subnet
resource "aws_subnet" "public_subnet02" { # Fixed resource name to avoid invalid characters
  cidr_block = "10.0.2.0/24"              # CIDR block for the public subnet
  vpc_id     = aws_vpc.my_vpc004.id
  tags = {
    Name = "my-public-subnet02" # Tag to name the public subnet
  }
}

# Create an internet gateway
resource "aws_internet_gateway" "my_igw01" { # Fixed resource name to avoid invalid characters
  vpc_id = aws_vpc.my_vpc004.id
  tags = {
    Name = "my-igw01" # Tag to name the internet gateway
  }
}

# Create a route table
resource "aws_route_table" "my_rt01" { # Fi
  vpc_id = aws_vpc.my_vpc004.id
  route {
    cidr_block = "0.0.0.0/0" # Route for all traffic
    gateway_id = aws_internet_gateway.my_igw01.id
  }
}

# Associate the public subnet with the route table
resource "aws_route_table_association" "public_subnet_assoc" {
  subnet_id      = aws_subnet.public_subnet02.id
  route_table_id = aws_route_table.my_rt01.id
}
