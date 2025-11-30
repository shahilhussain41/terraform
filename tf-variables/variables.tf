# Variable to define the instance type for the EC2 instance
variable "instance_type" {
  description = "The type of instance to create"
  type        = string
  default     = "t2.micro" # Default instance type (e.g., t2.micro)

  # Validation to ensure the instance type is one of the allowed values
  validation {
    condition     = contains(["t2.micro", "t2.small", "t2.medium"], var.instance_type)
    error_message = "Instance type must be one of: t2.micro, t2.small, t2.medium"
  }
}

# Variable to define the size of the root volume in GiB
variable "root_volume_size" {
  description = "The size of the root volume in GiB"
  type        = number
  default     = 8 # Default size of the root volume in GiB
}

# Variable to define the type of the root volume
variable "root_volume_type" {
  description = "The type of the root volume"
  type        = string
  default     = "gp2" # Default type of the root volume (e.g., gp2 for General Purpose SSD)
}

# Variable to define a combined configuration for the EC2 instance
variable "ec2_config" {
  description = "Configuration for the EC2 instance"
  type = object({
    v_size = number # Size of the instance (e.g., 8 for 8 GiB)
    v_type = string # Type of the instance (e.g., t2.micro)
  })

  # Default values for the combined configuration
  default = {
    v_size = 8          # Default size of the instance (e.g., 8 GiB)
    v_type = "t2.micro" # Default type of the instance (e.g., t2.micro)
  }
}

# Additional variables of map type can be added below

variable "additional_tags" {
  description = "Additional tags for the EC2 instance"
  type        = map(string) # Map of additional tags (key-value pairs)
  default     = {}          # Default value is an empty map

}
