data "aws_route53_zone" "main" {
    name = "sctp-sandbox.com"
}

resource "aws_route53_record" "www" {
    zone_id = data.aws_route53_zone.main.zone_id
    name = aws_s3_bucket.static_bucket.bucket
    type = "A"
  
    alias {
      name                   = aws_s3_bucket_website_configuration.wwww.website_domain
      zone_id                = aws_s3_bucket.static_bucket.hosted_zone_id
      evaluate_target_health = false
    }

}