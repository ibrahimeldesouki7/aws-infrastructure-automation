terraform {
  backend "s3" {
    bucket = "infra-bucket-1011"
    key = "infra/state.tfstate"
    region = "us-east-1"
  }
  
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.3"
    }
  }
}