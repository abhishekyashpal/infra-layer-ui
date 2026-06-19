module "s3" {
  source = "../../modules/s3"

  bucket_name = var.bucket_name
  tags        = var.tags
}

module "cloudfront" {
  source = "../../modules/cloudfront"

  bucket_name        = module.s3.bucket_name
  bucket_domain_name = module.s3.bucket_domain_name
  tags               = var.tags
}

resource "aws_s3_bucket_policy" "allow_cloudfront" {
  bucket = module.s3.bucket_id

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Sid    = "AllowCloudFrontServicePrincipalReadOnly"
        Effect = "Allow"

        Principal = {
          Service = "cloudfront.amazonaws.com"
        }

        Action = "s3:GetObject"

        Resource = "${module.s3.bucket_arn}/*"

        Condition = {
          StringEquals = {
            "AWS:SourceArn" = module.cloudfront.distribution_arn
          }
        }
      }
    ]
  })
}

module "github_oidc" {
  source = "../../modules/github_oidc"

  github_repo                 = var.github_repo
  github_branch               = var.github_branch
  s3_bucket_arn               = module.s3.bucket_arn
  cloudfront_distribution_arn = module.cloudfront.distribution_arn
  tags                        = var.tags
}
