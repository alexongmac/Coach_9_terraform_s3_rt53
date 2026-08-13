output "bucket_name" {
  description = "Name of the S3 bucket"
  value       = aws_s3_bucket.static_bucket.id
}

output "bucket_website_endpoint" {
  description = "Website endpoint of the S3 bucket"
  value       = aws_s3_bucket_website_configuration.wwww.website_endpoint
}

output "bucket_regional_domain_name" {
  description = "Regional domain name of the S3 bucket"
  value       = aws_s3_bucket.static_bucket.bucket_regional_domain_name
}

output "route53_record_name" {
  description = "Route53 record name"
  value       = aws_s3_bucket.static_bucket.bucket
}

output "route53_fqdn" {
  description = "Route53 record FQDN"
  value       = "${aws_route53_record.www.name}"
}
