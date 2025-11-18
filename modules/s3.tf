resource "aws_s3_bucket" "bucket" {
  bucket_prefix = "web-app-1-data-1312new"
  force_destroy = true
}

resource "aws_s3_bucket_versioning" "bucket_versioning1" {
  bucket = aws_s3_bucket.bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "bucket_crypto_conf1" {
  bucket = aws_s3_bucket.bucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

