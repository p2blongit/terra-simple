resource "aws_s3_bucket" "bucket2" {
  bucket_prefix = "web-app-1-data-1821new"
  force_destroy = true
}

resource "aws_s3_bucket_versioning" "bucket_versioning2" {
  bucket = aws_s3_bucket.bucket2.id

  versioning_configuration {
    status = "Enabled"
  }
}


resource "aws_s3_bucket_server_side_encryption_configuration" "bucket_crypto_conf2" {
  bucket = aws_s3_bucket.bucket2.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}
