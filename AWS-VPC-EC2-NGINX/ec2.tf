# Create an EC2 instance
resource "aws_instance" "Nginxserver" {
    ami           = "ami-084568db4383264d4"     # Amazon Linux 2 AMI ID
    instance_type = "t2.micro"                  # Specifies the instance type (e.g., t2.micro)
    subnet_id     = aws_subnet.public_subnet02.id # Reference to the public subnet ID where the instance will be launched
    vpc_security_group_ids = [aws_security_group.nginx-sg.id] # Reference to the security group for the instance
    associate_public_ip_address = true # Associate a public IP address with the instance

    # User data script to configure the instance on launch
    user_data = <<-EOF
                                #!/bin/bash
                                sudo yum install nginx -y # Install Nginx web server
                                sudo systemctl start nginx # Start Nginx service
                                EOF
    
    # Tags to assign metadata to the EC2 instance
    tags = {
        Name = "Nginxserver" # Tag to name the EC2 instance
    }
}
