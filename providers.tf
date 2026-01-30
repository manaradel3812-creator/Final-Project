terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
  backend "s3" {
    bucket         = "tfs3finalproject " # الاسم اللي اخترتيه
    key            = "dev/terraform.tfstate"    # المسار جوه الـ bucket
    region         = "us-east-1"
    dynamodb_table = "terraform-locks"          # اسم الجدول
    encrypt        = true                       # تشفير الملف للأمان
  }
}
provider "aws" {
  region     = "us-east-1"
  access_key = "##"
  secret_key = "##"
}