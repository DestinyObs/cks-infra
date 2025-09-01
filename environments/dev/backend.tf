terraform {
  backend "s3" {
    bucket         = "ccks-infra-dev-tfstate"
    key            = "dev/terraform.tfstate"
    region         = "us-east-2"
    encrypt        = true
  }
}
