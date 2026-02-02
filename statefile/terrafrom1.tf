terraform {
  required_providers {
    aws = {
        source = "hashicorp/aws"
        version = "~> 4.0"
    }
  }


// backend 

  backend "s3" {                             # configuring s3 as backend for state file
    bucket = "my-terraform-state-bucket"     # s3 bucket name
    key    = "path/to/my/terraform.tfstate"  # path within the bucket
    region = "us-west-2"   
    dynamodb_table = "my-terraform-state-table"  # dynamodb table for state locking
  }
}