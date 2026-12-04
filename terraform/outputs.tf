output "project_id" {
  description = "ID of the Vercel project"
  value       = vercel_project.runbook
}

output "defaul_url" {
  description = "Default public address of the site"
  value       = "https://${var.project_name}.vercel.app"
}

