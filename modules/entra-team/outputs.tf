output "group_id" {
  value = azuread_group.this.object_id
}

output "group_name" {
  value = azuread_group.this.display_name
}

output "user_upns" {
  value = [for u in azuread_user.this : u.user_principal_name]
}