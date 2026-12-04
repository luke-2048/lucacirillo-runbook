resource "vercel_project" "runbook" {

  name = var.project_name

  root_directory = "site"


  git_repository = {
    type              = "github"
    repo              = var.github_repo
    production_branch = "main"
  }

}
