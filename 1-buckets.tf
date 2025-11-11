# This the bucket for terraform state file
resource "aws_s3_bucket" "demo_bucket" {
  bucket = "my-jmc-terra-bucket-12345"

  tags = {
    Name        = "Demo bucket"
    Environment = "Dev"
    Creator     = "Terraform"
  }
}

resource "aws_s3_bucket_versioning" "versioning" {
  bucket = aws_s3_bucket.demo_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}
