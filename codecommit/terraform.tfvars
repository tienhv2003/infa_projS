aws_region = "ap-northeast-1"

repositories = {
  "sbr-buhinhyo-src-business" = {
    description    = "Source code repository for screen/batch (Java source)."
    default_branch = "main"
  }
  "sbr-buhinhyo-src-common" = {
    description    = "Source code repository for common source of both screen/batch (Java source)."
    default_branch = "main"
  }
  "sbr-buhinhyo-src-common-web" = {
    description    = "Source code repository for common source for only screen (Java source)."
    default_branch = "main"
  }
  "sbr-buhinhyo-src-util" = {
    description    = "AI plan, readme, handbook, guide, mock data."
    default_branch = "main"
  }
  "sbr-buhinhyo-src-shell" = {
    description    = "Source code repository for shell script source."
    default_branch = "main"
  }
  "sbr-buhinhyo-src-cobol" = {
    description    = "Source code repository for cobol source."
    default_branch = "main"
  }
  "sbr-buhinhyo-src-db2" = {
    description    = "Repository for storage migration script db2, ddl, dml."
    default_branch = "main"
  }
}

iam_group_permissions = {
  "sbrc-member-admin-group"     = "arn:aws:iam::aws:policy/AWSCodeCommitFullAccess"
  "sbrc-member-developer-group" = "arn:aws:iam::aws:policy/AWSCodeCommitPowerUser"
  "sbrc-member-readonly-group"  = "arn:aws:iam::aws:policy/AWSCodeCommitReadOnly"
}