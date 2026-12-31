variable "palo_alto_local_rulestack_lookup" {
  description = <<EOT
Map of palo_alto_local_rulestack_lookup, attributes below
Required:
    - name
    - resource_group_name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    name                = string
    resource_group_name = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.palo_alto_local_rulestack_lookup : (
        (can(regex("^[a-zA-Z0-9-]{1,128}$", v.name))) && (!can(regex("^-|-$", v.name)))
      )
    ])
    error_message = "all of: may only contain alphanumeric characters and dashes, and must be between 1 and 128 characters in length; cannot start or end with a `-`"
  }
  validation {
    condition = alltrue([
      for k, v in var.palo_alto_local_rulestack_lookup : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.palo_alto_local_rulestack_lookup : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.palo_alto_local_rulestack_lookup : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.palo_alto_local_rulestack_lookup : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
}

