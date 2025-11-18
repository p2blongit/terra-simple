#Configure the AWS Provider
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1" # Replace with your desired region
}

module "sun-design-mod" {  # Module block needs to be defined in main.tf. It will automatically call all the files defining resources.
  source = "./modules" 
}
  
