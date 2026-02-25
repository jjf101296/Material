terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.8.0"
    }
  }
}

provider "aws" {
  region = "us-east-1" 
}

# Main VPC
resource "aws_vpc" "my_vpc" {  
  cidr_block       = "10.0.0.0/16"
  instance_tenancy = "default"

  tags = {
    Name = "Terra-VPC"
  }
}

# Public Subnet
resource "aws_subnet" "pubsub" {
  vpc_id     = aws_vpc.my_vpc.id 
  cidr_block = "10.0.1.0/24"

  tags = {
    Name = "Terra-Public-Subnet"
  }
}

# Private Subnet
resource "aws_subnet" "prisub" {
  vpc_id     = aws_vpc.my_vpc.id  
  cidr_block = "10.0.2.0/24"

  tags = {
    Name = "Terra-Private-Subnet"
  }
}

# S3 Bucket
resource "aws_s3_bucket" "example" {
  bucket = "my-tf-test-bucket-1108" 

  tags = {
    Name        = "My bucket"
    Environment = "Dev"
  }
}
