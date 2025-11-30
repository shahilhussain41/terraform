# Define a variable for the AWS region
variable "region" {
    # Description of the variable
    description = "The AWS region to deploy the instance in"
    
    # Specify the type of the variable
    type = string
    
    # Default value for the variable
    default = "us-east-1"
}
