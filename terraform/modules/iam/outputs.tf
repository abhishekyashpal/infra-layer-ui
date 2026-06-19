output "access_key" {
  value = aws_iam_access_key.github_actions.id
}

output "secret_key" {
  value     = aws_iam_access_key.github_actions.secret
  sensitive = true
}