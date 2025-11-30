# Define a security group for the NGINX server
resource "aws_security_group" "nginx-sg" {
    # Specify the VPC where this security group will be created
    vpc_id = aws_vpc.my_vpc004.id # Reference to the VPC ID

    # Inbound rule to allow HTTP traffic
    ingress {
        from_port   = 80                # Start of the port range (HTTP)
        to_port     = 80                # End of the port range (HTTP)
        protocol    = "tcp"             # Protocol to allow (TCP)
        cidr_blocks = ["0.0.0.0/0"]     # Allow traffic from any IP address
    }

    # outbound rule to allow all traffic (optional, can be adjusted as needed)
    egress {
        from_port   = 0                 # Start of the port range (all traffic)
        to_port     = 0                 # End of the port range (all traffic)
        protocol    = "-1"              # Protocol to allow (all protocols)
        cidr_blocks = ["0.0.0.0/0"]     # Allow traffic to any IP address
    }
    tags = {
      Name = "nginx-sg" # Tag to name the security group
    }
}