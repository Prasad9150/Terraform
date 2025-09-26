terraform {
  backend "s3" {
    bucket = "ansiblebucket56411"
    key    = "state/terraform.tfstate"
    region = "us-east-1"
  }
}
