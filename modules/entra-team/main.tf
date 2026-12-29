resource "azuread_user" "this" {
  for_each = var.members

  user_principal_name   = "${each.key}@${var.domain}"
  display_name          = each.value.display_name
  mail_nickname         = replace(each.key, ".", "")
  job_title             = each.value.job_title
  department            = upper(var.team_name)
  password              = var.initial_password
  force_password_change = true
}

resource "azuread_group" "this" {
  display_name     = "ck-${var.team_name}-team"
  description      = var.description
  security_enabled = true
  members          = [for u in azuread_user.this : u.object_id]
}