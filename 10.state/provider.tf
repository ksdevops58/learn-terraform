terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.70.0"
    }
  }
}

terraform {
backend "s3" {
  bucket = "ssknsdevops"
  key = "remot-state-demo.tfstate"
  region = "us-east-1"
  encrypt = true
  use_lockfile = true
}
}

provider "aws" {
region = "us-east-1"
}

