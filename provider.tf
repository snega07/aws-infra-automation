terraform{
    required_providers {
        aws = {
            source = "hashicorp/aws"
            version = "~> 6.50"
        }
    }
}

provider "aws" {
    region = "ap-south-1"
}

provider "aws" {
    alias  = "ap-south-2"
    region = "ap-south-2"
}