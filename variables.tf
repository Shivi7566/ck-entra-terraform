variable "domain" {
  description = "Tenant domain"
  type        = string
}

variable "initial_password" {
  description = "First password for new users"
  type        = string
  sensitive   = true
}
variable "teams" {
  description = "All teams. Key = team name"
  type = map(object({
    description = string
    members = map(object({
      display_name = string
      job_title    = string
    }))
  }))
}