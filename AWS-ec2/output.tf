# Output block to expose the public IP address of the EC2 instance
output "aws_instance_public_id" {
  # The value retrieves the public IP address of the EC2 instance named "myserver"
  value = aws_instance.myserver.public_ip
  
  # Description provides context about the output
  description = "The public IP address of the EC2 instance"
}