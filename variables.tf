
variable "policy_root" {
  description = "Resource hierarchy node to apply the policy to: can be one of `organization`, `folder`, or `project`."
  type        = string
  default     = "organization"
  validation {
    condition     = contains(["organization", "folder", "project"], var.policy_root)
    error_message = "policy_root should be one of organization, folder, or project"
  }
}

variable "policy_root_id" {
  description = "The policy root id, either of organization_id, folder_id or project_id"
  type        = string
  default     = null
}

variable "policy_type" {
  description = "The constraint type to work with (either 'boolean' or 'list')"
  type        = string
  default     = "list"
}

variable "constraint" {
  description = "The constraint to be applied"
  type        = string
}
variable "custom_constraint" {
  description = "Custom Constraint definition"
  type = object({
    action_type    = string
    condition      = string
    description    = string
    display_name   = string
    method_types   = optional(list(string), ["CREATE", "UPDATE"])
    resource_types = list(string)
  })
  default = null
  #validation {
  #  condition     = alltrue([for mt in var.custom_constraint.method_types : mt == "CREATE" || mt == "UPDATE" || mt == "DELETE" || mt == "ALL"])
  #  error_message = "method_types must be one of CREATE, UPDATE, DELETE or ALL"
  #}
  #validation {
  #  condition     = var.custom_constraint.action_type == "ALLOW" || var.custom_constraint.action_type == "DENY"
  #  error_message = "action_type must be either ALLOW or DENY"
  #}
}

variable "custom_constraint_prefix" {
  description = "Prefix to add to custom constraint names to avoid conflicts since constraint names cannot be reused after deletion."
  type        = string
  default     = ""
  validation {
    condition     = can(regex("^[A-Za-z0-9]*$", var.custom_constraint_prefix))
    error_message = "The custom_constraint_prefix must be alphanumeric."
  }
}
variable "custom_constraint_suffix" {
  description = "Suffix to add to custom constraint names to avoid conflicts since constraint names cannot be reused after deletion."
  type        = string
  default     = ""
  validation {
    condition     = can(regex("^[A-Za-z0-9]*$", var.custom_constraint_suffix))
    error_message = "The custom_constraint_suffix must be alphanumeric."
  }
}

#variable "exclude_folders" {
#  description = "Set of folders to exclude from the policy"
#  type        = set(string)
#  default     = []
#}

#variable "exclude_projects" {
#  description = "Set of projects to exclude from the policy"
#  type        = set(string)
#  default     = []
#}

variable "inherit_from_parent" {
  description = "Determines the inheritance behavior for this policy (only supported on list constraints)"
  type        = bool
  default     = "false"
}
variable "organization_id" {
  description = "Organization ID"
  type        = string
  default     = ""

  validation {
    condition     = can(regex("^[0-9]*$", var.organization_id))
    error_message = "The organization_id must be a string of digits."
  }
}

variable "rules" {
  description = "List of rules per policy. Up to 10."
  type = list(object(
    {
      enforcement = bool
      allow       = optional(list(string), [])
      deny        = optional(list(string), [])
      conditions = optional(list(object(
        {
          description = string
          expression  = string
          title       = string
          location    = string
        }
      )), [])
    }
  ))
  default = []
}
