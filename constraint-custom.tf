
### NOTE: Constraint names cannot be reused after they have been deleted

# gcloud org-policies list-custom-constraints --organization=ORGANIZATION_ID
# gcloud org-policies describe-custom-constraint CONSTRAINT_NAME --organization=ORGANIZATION_ID
# gcloud org-policies list --organization=ORGANIZATION_ID
# gcloud org-policies list --folder=FOLDER_ID
# gcloud org-policies describe CONSTRAINT --folder=FOLDER_ID

## https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/org_policy_custom_constraint
###-----------------------------------
### Manage a custom constraint
###-----------------------------------
resource "google_org_policy_custom_constraint" "self" {
  count = var.policy_type == "custom" && var.custom_constraint != null && var.policy_root == "organization" ? 1 : 0

  name           = "custom.${var.custom_constraint_prefix}${var.constraint}${var.custom_constraint_suffix}"
  action_type    = var.custom_constraint.action_type
  condition      = var.custom_constraint.condition
  description    = var.custom_constraint.description
  display_name   = var.custom_constraint.display_name
  method_types   = var.custom_constraint.method_types
  parent         = "organizations/${var.policy_root_id}"
  resource_types = var.custom_constraint.resource_types
}

###-----------------------------------
### Use a custom constraint
###-----------------------------------
resource "google_org_policy_policy" "custom" {
  count = var.policy_type == "custom" && var.custom_constraint == null && var.organization_id != null ? 1 : 0

  name = "organizations/${var.organization_id}/policies/custom.${var.custom_constraint_prefix}${var.constraint}${var.custom_constraint_suffix}"
  #parent = "organizations/123456789" # can be folder or project too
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

  #dry_run_spec {
  #  inherit_from_parent = false
  #  reset               = false
  #  rules {
  #    enforce = "FALSE"
  #    #  values= null
  #    #  allow_all= null
  #    #  deny_all= null
  #    #  condition= null
  #    #  parameters= null
  #  }
  #}
}
