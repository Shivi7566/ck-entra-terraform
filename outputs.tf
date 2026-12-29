output "groups" {
  value = { for k, m in module.team : k => m.group_name }
}

output "users" {
  value = { for k, m in module.team : k => m.user_upns }
}