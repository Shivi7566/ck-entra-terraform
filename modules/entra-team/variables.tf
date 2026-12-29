variable "team_name" {
  description = "Short team name, for example it or hr"
  type        = string
}

variable "description" {
  description = "Group description"
  type        = string
  default     = "Managed by Terraform"
}

variable "domain" {
  description = "Tenant domain for the user UPNs"
  type        = string
}

variable "members" {
  description = "Users in this team. Key = user name before the @"
  type = map(object({
    display_name = string
    job_title    = string
  }))
}

variable "initial_password" {
  description = "First password for new users"
  type        = string
  sensitive   = true
}