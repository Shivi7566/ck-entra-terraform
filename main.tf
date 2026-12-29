module "team" {
  source   = "./modules/entra-team"
  for_each = var.teams

  team_name        = each.key
  description      = each.value.description
  domain           = var.domain
  initial_password = var.initial_password
  members          = each.value.members
}

moved {
  from = module.it_team
  to   = module.team["it"]
}

moved {
  from = module.hr_team
  to   = module.team["hr"]
}