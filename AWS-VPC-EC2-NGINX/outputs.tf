# Output the website endpoint URL

output "instance_public_ip" {
    description = "the instance IP of EC2 instance" # Description of the output
    value       = aws_instance.Nginxserver.public_ip # Instance ID of the EC2 instance
}

output "instance_public_url" {
    description = "the url access the ngnix server" # Description of the output
    value       = "http://${aws_instance.Nginxserver.public_ip}" # Public URL of the EC2 instance
}