output "repositories" {
  description = "Information of all created repositories"
  value = {
    for name, repo in aws_codecommit_repository.this : name => {
      clone_url_http = repo.clone_url_http
      clone_url_ssh  = repo.clone_url_ssh
      arn            = repo.arn
    }
  }
}