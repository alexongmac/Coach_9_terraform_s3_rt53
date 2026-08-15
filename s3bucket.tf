###################
##  s3 Bucket #####
###################

locals {
  name_prefix = var.name_prefix
}


resource "aws_s3_bucket" "static_bucket" {
    bucket = "${local.name_prefix}.sctp-sandbox.com"
    force_destroy = true
    
    tags = {
      Name = "${local.name_prefix}_static_website_bucket"
    }
  
}

resource "aws_s3_bucket_public_access_block" "enable_public_access" {
    bucket = aws_s3_bucket.static_bucket.bucket

    block_public_acls = false
    block_public_policy = false
    ignore_public_acls = false
    restrict_public_buckets = false
}

resource "aws_s3_bucket_website_configuration" "wwww" {
    bucket = aws_s3_bucket.static_bucket.bucket
    index_document {
        suffix = "index.html"
      
    }
}

resource "aws_s3_bucket_ownership_controls" "ownership" {
    bucket = aws_s3_bucket.static_bucket.bucket
    rule {
      object_ownership = "BucketOwnerEnforced"
    }

}

resource "aws_s3_bucket_policy" "allow_public_access" {
  bucket = aws_s3_bucket.static_bucket.bucket

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "PublicReadGetObject"
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${aws_s3_bucket.static_bucket.arn}/*"
      },
      {
        Sid       = "PublicListBucket"
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:ListBucket"
        Resource  = aws_s3_bucket.static_bucket.arn
      }
    ]
  })
}