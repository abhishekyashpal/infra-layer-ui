variable "aws_region" {
  type = string
}

variable "bucket_name" {
  type = string
}

variable "github_repo" {
  type = string
}

variable "github_branch" {
  type    = string
  default = "master"
}

variable "tags" {
  type    = map(string)
  default = {}
}
