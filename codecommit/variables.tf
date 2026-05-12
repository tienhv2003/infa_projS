variable "aws_region" {
  type    = string
  default = "ap-northeast-1"
}

# Repositories mapping
variable "repositories" {
  description = "Map the repositories to be created"
  type = map(object({
    description    = string
    default_branch = "main"
  }))
}

variable "iam_group_permissions" {
  description = "Assign IAM groups to CodeCommit permission levels"
  type        = map(string)
}