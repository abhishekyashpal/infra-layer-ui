output "cloudfront_url" {
  value = module.cloudfront.domain_name
}

output "distribution_id" {
  value = module.cloudfront.distribution_id
}

output "github_role_arn" {
  value = module.github_oidc.role_arn
}