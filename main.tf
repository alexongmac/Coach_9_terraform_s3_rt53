###################
##  s3 Bucket #####
###################

locals {
  name_prefix= var.name_prefix
}


resource "aws_s3_bucket" "static_bucket" {
    bucket = "${locals.name_prefix}.sctp-sandbox.com"
    force_destroy = true
    
    tags = {
      Name = "${locals.name_prefix}_static_website_bucket"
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

resource "aws_s3_bucket_acl" "control" {
    bucket = aws_s3_bucket.static_bucket.bucket
    depends_on = [ 
        aws_s3_bucket_public_access_block.enable_public_access,
        aws_s3_bucket_ownership_controls.ownership
     ]
     acl = "bucket-owner-full-control"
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
        Action    = [
          "s3:GetObject",
          "s3:ListBucket"
        ]
        Resource = [
          "arn:aws:s3:::alexs3.sctp-sandbox.com/*",
          "arn:aws:s3:::alexs3.sctp-sandbox.com"
        ]
      }
    ]
  })
}