/**
 * # terraform-google-organization-policies
 *
 * [![Releases](https://img.shields.io/github/v/release/wisk-aero-oss/terraform-google-organization-policies)](https://github.com/wisk-aero-oss/terraform-google-organization-policies/releases)
 *
 * [Terraform Module Registry](https://registry.terraform.io/modules/wisk-aero-oss/organization-policies/google)
 *
 * Terraform module to manage GCP Organization Policy Constraints
 *
 * ## Google Documentation
 *
 * - [Organization Overview](https://cloud.google.com/resource-manager/docs/organization-policy/overview)
 * - [Organization policy constraints][constraintDocumentation]
 *
 * ``` bash
 * gcloud org-policies describe
 * gcloud org-policies list --show-unset
 * gcloud org-policies list-custom-constraints
 * gcloud org-policies set-custom-constraint CONSTRAINT_PATH
 * gcloud resource-manager org-policies list --show-unset
 * ```
 *
 * [constraintDocumentation]: https://cloud.google.com/resource-manager/docs/organization-policy/org-policy-constraints
 *
 */

# Reference
#   https://github.com/terraform-google-modules/terraform-google-org-policy

locals {
  policy_root = format("%s%s", var.policy_root, "s")
  rules = [
    for k, v in var.rules :
    merge(v, {
      allow_list_length = length(v.allow),
      deny_list_length  = length(v.deny),
      enforcement       = length(v.allow) > 0 || length(v.deny) > 0 ? null : v.enforcement,
      values            = [{ allow = v.allow, deny = v.deny }]
    })
  ]
}
