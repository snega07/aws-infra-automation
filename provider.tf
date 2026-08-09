terraform{
    required_version = ">= 1.14"

    required_providers {
        aws = {
            source  = "hashicorp/aws"
            version = "~> 6.0"
        }


        random = {
            source  = "hashicorp/random"
            version = "~> 3.7"
    }

    }

    backend "s3" {
    bucket         = "project-letz-go-tfstate"
    key            = "infra-automation/terraform.tfstate"
    region         = "ap-south-1"
    use_lockfile = true
    encrypt        = true
}

}



provider "aws" {
    region = var.region

    default_tags{
        tags= var.tags
    }
   
}

provider "aws" {
    region = var.secondary_region
    alias = "secondary"
}