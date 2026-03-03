
<!-- BEGIN_TF_DOCS -->
# terraform-google-organization-policies

[![Releases](https://img.shields.io/github/v/release/wisk-aero-oss/terraform-google-organization-policies)](https://github.com/wisk-aero-oss/terraform-google-organization-policies/releases)

[Terraform Module Registry](https://registry.terraform.io/modules/wisk-aero-oss/organization-policies/google)

Terraform module to manage GCP Organization Policy Constraints

## Google Documentation

- [Organization Overview](https://cloud.google.com/resource-manager/docs/organization-policy/overview)
- [Organization policy constraints][constraintDocumentation]

``` bash
gcloud org-policies describe
gcloud org-policies list --show-unset
gcloud org-policies list-custom-constraints
gcloud org-policies set-custom-constraint CONSTRAINT_PATH
gcloud resource-manager org-policies list --show-unset
```

[constraintDocumentation]: https://cloud.google.com/resource-manager/docs/organization-policy/org-policy-constraints

## Usage

Basic usage of this module is as follows:

```hcl
module "example" {
    source = "wisk-aero-oss/<module-name>/google"
    # Recommend pinning every module to a specific version
    # version = "x.x.x"
    # Required variables
        constraint =
}
```

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.3.7 |
| <a name="requirement_google"></a> [google](#requirement\_google) | >= 4.51.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_google"></a> [google](#provider\_google) | 7.1.1 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [google_org_policy_custom_constraint.self](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/org_policy_custom_constraint) | resource |
| [google_org_policy_policy.custom](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/org_policy_policy) | resource |
| [google_org_policy_policy.policy_boolean](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/org_policy_policy) | resource |
| [google_org_policy_policy.policy_list](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/org_policy_policy) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_constraint"></a> [constraint](#input\_constraint) | The constraint to be applied | `string` | n/a | yes |
| <a name="input_custom_constraint"></a> [custom\_constraint](#input\_custom\_constraint) | Custom Constraint definition | <pre>object({<br/>    action_type    = string<br/>    condition      = string<br/>    description    = string<br/>    display_name   = string<br/>    method_types   = optional(list(string), ["CREATE", "UPDATE"])<br/>    resource_types = list(string)<br/>  })</pre> | `null` | no |
| <a name="input_custom_constraint_prefix"></a> [custom\_constraint\_prefix](#input\_custom\_constraint\_prefix) | Prefix to add to custom constraint names to avoid conflicts since constraint names cannot be reused after deletion. | `string` | `""` | no |
| <a name="input_custom_constraint_suffix"></a> [custom\_constraint\_suffix](#input\_custom\_constraint\_suffix) | Suffix to add to custom constraint names to avoid conflicts since constraint names cannot be reused after deletion. | `string` | `""` | no |
| <a name="input_inherit_from_parent"></a> [inherit\_from\_parent](#input\_inherit\_from\_parent) | Determines the inheritance behavior for this policy (only supported on list constraints) | `bool` | `"false"` | no |
| <a name="input_organization_id"></a> [organization\_id](#input\_organization\_id) | Organization ID | `string` | `""` | no |
| <a name="input_policy_root"></a> [policy\_root](#input\_policy\_root) | Resource hierarchy node to apply the policy to: can be one of `organization`, `folder`, or `project`. | `string` | `"organization"` | no |
| <a name="input_policy_root_id"></a> [policy\_root\_id](#input\_policy\_root\_id) | The policy root id, either of organization\_id, folder\_id or project\_id | `string` | `null` | no |
| <a name="input_policy_type"></a> [policy\_type](#input\_policy\_type) | The constraint type to work with (either 'boolean' or 'list') | `string` | `"list"` | no |
| <a name="input_rules"></a> [rules](#input\_rules) | List of rules per policy. Up to 10. | <pre>list(object(<br/>    {<br/>      enforcement = bool<br/>      allow       = optional(list(string), [])<br/>      deny        = optional(list(string), [])<br/>      conditions = optional(list(object(<br/>        {<br/>          description = string<br/>          expression  = string<br/>          title       = string<br/>          location    = string<br/>        }<br/>      )), [])<br/>    }<br/>  ))</pre> | `[]` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_constraint"></a> [constraint](#output\_constraint) | Policy Constraint Identifier without constraints/ prefix |
| <a name="output_policy_root"></a> [policy\_root](#output\_policy\_root) | Policy Root in the hierarchy for the given policy |
| <a name="output_policy_root_id"></a> [policy\_root\_id](#output\_policy\_root\_id) | Project Root ID at which the policy is applied |

<!-- END_TF_DOCS -->
