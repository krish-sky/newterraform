terraform {
    required_providers {
        aws = {
            source = "hashicorp/aws"
            version = "6.33.0"
        }
    }
    backend "s3" {
    bucket         = "sky-aws-s3"
    key            = "sky-remote-s3.tfstate"
    region         = "us-east-1"
    encrypt        = true
    
    # Enables native S3 locking
    use_lockfile   = true 
  }
}

provider "aws" {
    region = "us-east-1"
}