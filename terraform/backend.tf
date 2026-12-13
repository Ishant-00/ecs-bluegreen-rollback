terraform {
  required_version = ">= 1.10"

  backend "s3" {
    bucket       = "uc13-tfstate-613821466151"
    key          = "uc13/terraform.tfstate"
    region       = "ap-southeast-2"
    use_lockfile = true
    encrypt      = true
  }

  required_providers {
    aws = { source = "hashicorp/aws", version = "~> 5.0" }
  }
}

provider "aws" {
  region = var.region
  default_tags {
    tags = {
      Project     = "uc13"
      Environment = "dev"
      Owner       = var.owner
    }
  }
}
