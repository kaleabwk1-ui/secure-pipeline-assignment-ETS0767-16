
# Main S3 bucket
resource "aws_s3_bucket" "test_bucket" {
  # checkov:skip=CKV2_AWS_62:Event notifications excluded from this demonstration
  # checkov:skip=CKV_AWS_144:Cross-region replication excluded from this demonstration
  bucket = "my-public-test-bucket-ets0767"

}

# Block all public access
resource "aws_s3_bucket_public_access_block" "test_bucket" {
  bucket = aws_s3_bucket.test_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# Enable KMS encryption
resource "aws_s3_bucket_server_side_encryption_configuration" "test_bucket" {
  bucket = aws_s3_bucket.test_bucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "aws:kms"
    }
  }
}

# Enable versioning
resource "aws_s3_bucket_versioning" "test_bucket" {
  bucket = aws_s3_bucket.test_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}

# Logging bucket
resource "aws_s3_bucket" "log_bucket" {
  bucket = "my-test-access-logs-ets0767"
}

# Secure logging bucket
resource "aws_s3_bucket_public_access_block" "log_bucket" {
  bucket = aws_s3_bucket.log_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "log_bucket" {
  bucket = aws_s3_bucket.log_bucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "aws:kms"
    }
  }
}

resource "aws_s3_bucket_versioning" "log_bucket" {
  bucket = aws_s3_bucket.log_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}

# Enable access logging
resource "aws_s3_bucket_logging" "test_bucket" {
  bucket        = aws_s3_bucket.test_bucket.id
  target_bucket = aws_s3_bucket.log_bucket.id
  target_prefix = "logs/"
}

# Lifecycle configuration for main bucket
resource "aws_s3_bucket_lifecycle_configuration" "test_bucket" {
  bucket = aws_s3_bucket.test_bucket.id

  rule {
    id     = "expire-old-objects"
    status = "Enabled"

    expiration {
      days = 365
    }
  }
}

# Advanced controls requiring additional AWS infrastructure:
# checkov:skip=CKV_AWS_144:Cross-region replication requires a destination bucket and IAM role
# checkov:skip=CKV2_AWS_62:Event notifications require an event destination
# Checkov exceptions for this educational demonstration
# checkov:skip=CKV_AWS_144:Cross-region replication not configured
# checkov:skip=CKV2_AWS_62:Event notifications not configured