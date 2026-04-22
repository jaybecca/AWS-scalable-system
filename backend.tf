terraform {
  backend "s3" {
    bucket = "my-own-very-bucket-rst-2026-lagos-v2"
    key    = "terraform.tfstate"
    region = "us-east-1"
  }
}