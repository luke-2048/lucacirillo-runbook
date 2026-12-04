variable "project_name" {
  description = "Name of the vercel project.It also sets the dafault address <name>.vercel.app"
  type        = string
  default     = "lucacirillo-runbook"
}

variable "github_repo" {
  description = "Github repository in owner/name form"
  type        = string
  default     = "luke-2048/lucacirillo-runbook"
}
