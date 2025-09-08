
# TODO: custom constraint

## https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/org_policy_custom_constraint
###-----------------------------------
### Manage a custom constraint
###-----------------------------------
#resource "google_org_policy_custom_constraint" "self" {
#  count = var.policy_type == "custom" ? 1 : 0
#
#  name         = "custom.disableGkeAutoUpgrade"
#  parent       = "organizations/123456789"
#  display_name = "Disable GKE auto upgrade"
#  description  = "Only allow GKE NodePool resource to be created or updated if AutoUpgrade is not enabled where this custom constraint is enforced."
#
#  action_type    = "ALLOW"
#  condition      = "resource.management.autoUpgrade == false"
#  method_types   = ["CREATE", "UPDATE"]
#  resource_types = ["container.googleapis.com/NodePool"]
#}

###-----------------------------------
### Use a custom constraint
###-----------------------------------
#resource "google_org_policy_policy" "bool" {
#  count = var.policy_type == "custom" ? 1 : 0
#
#  name   = "organizations/123456789/policies/${google_org_policy_custom_constraint.self.name}"
#  parent = "organizations/123456789"
#
#  spec {
#    rules {
#      enforce = "TRUE"
#    }
#  }
#}
