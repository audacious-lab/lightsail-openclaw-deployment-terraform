terraform {
    required_version = "=1.14.6"
    required_providers {
        aws = {
            source = "hashicorp/aws"
            version = "~> 5.35.0"
        }
        local = {
            source = "hashicorp/local"
            version = "~> 2.5.0"
        }
    }
}

provider "aws" {
  region = var.region
}