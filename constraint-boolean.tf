
###-----------------------------------
### Manage a boolean constraint
###-----------------------------------
resource "google_org_policy_policy" "policy_boolean" {
  count  = var.policy_type == "boolean" ? 1 : 0
  name   = "${local.policy_root}/${var.policy_root_id}/policies/${var.constraint}"
  parent = "${local.policy_root}/${var.policy_root_id}"

  spec {
    dynamic "rules" {
      for_each = local.rules
      content {
        enforce = rules.value.enforcement != false ? "TRUE" : "FALSE"
        dynamic "condition" {
          for_each = { for k, v in rules.value.conditions : k => v if length(rules.value.conditions) > 0 }
          content {
            description = condition.value.description
            expression  = condition.value.expression
            location    = condition.value.location
            title       = condition.value.title
          }
        }
      }
    }
  }
}

###
### Exclude from policy (boolean constraint)
###
# Only if managing organization policy
#resource "google_org_policy_policy" "policy_boolean_exclude" {
#  for_each = local.boolean_policy ? var.exclude_folders : []
#
#  name   = "folders/${each.value}/policies/${var.constraint}"
#  parent = "folders/${each.value}"
#  name   = "${local.policy_root}/${var.policy_root_id}/policies/${var.constraint}"
#  parent = "${local.policy_root}/${var.policy_root_id}"
#
#  spec {
#    rules {
#      enforce = "FALSE"
#    }
#  }
#}
