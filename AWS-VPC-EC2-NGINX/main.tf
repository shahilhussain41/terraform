terraform {
    required_providers {
        aws = {
            source  = "hashicorp/aws" # Specifies the AWS provider source, which is maintained by HashiCorp
            version = "5.93.0"        # Specifies the version of the AWS provider to ensure compatibility
        }
    }
}