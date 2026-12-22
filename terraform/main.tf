resource "aws_s3_bucket" "test_bucket" {
  bucket = "my-public-test-bucket-ets0767"
}

resource "aws_s3_bucket_acl" "test_acl" {
  bucket = aws_s3_bucket.test_bucket.id
  acl    = "public-read"
}