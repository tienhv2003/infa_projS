terraform {
  required_version = ">= 1.3.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# -----------------------------------------------
# 1. Bulk creation of repositories
# -----------------------------------------------
resource "aws_codecommit_repository" "this" {
  for_each = var.repositories

  repository_name = each.key
  description     = each.value.description

  tags = {
    ManagedBy = "Terraform"
  }
}

# -----------------------------------------------
# 2. Create a README file to initialize the repository (main branch)
# -----------------------------------------------
resource "aws_codecommit_repository_file" "readme" {
  for_each = var.repositories

  repository_name = aws_codecommit_repository.this[each.key].repository_name
  branch_name     = each.value.default_branch
  file_path       = "README.md"
  file_content    = "# ${each.key}\n${each.value.description}"
  commit_message  = "Initial commit"
}

# -----------------------------------------------
# 3. Attach a policy to the IAM group
# -----------------------------------------------
resource "aws_iam_group_policy_attachment" "codecommit" {
  for_each = var.iam_group_permissions

  group      = each.key
  policy_arn = each.value
}