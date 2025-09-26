resource "aws_s3_bucket" "example" {
  bucket = "ansiblebucket56411" # Replace with your unique bucket name
  tags = {
    Name        = "MyBucket"
    Environment = "Dev"
  }

}