resource "aws_iam_user" "github_actions" {
  name = "github-actions-ui"
}

resource "aws_iam_user_policy" "github_actions" {

  name = "github-actions-ui-policy"
  user = aws_iam_user.github_actions.name

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Action = [
          "s3:*",
          "cloudfront:CreateInvalidation"
        ]

        Resource = "*"
      }
    ]
  })
}

resource "aws_iam_access_key" "github_actions" {
  user = aws_iam_user.github_actions.name
}