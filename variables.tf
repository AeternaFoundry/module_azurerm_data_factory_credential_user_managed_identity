variable "data_factory_credential_user_managed_identities" {
  description = <<EOT
Map of data_factory_credential_user_managed_identities, attributes below
Required:
    - data_factory_id
    - identity_id
    - name
Optional:
    - annotations
    - description
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    data_factory_id = string
    identity_id     = string
    name            = string
    annotations     = optional(list(string))
    description     = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.data_factory_credential_user_managed_identities : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_credential_user_managed_identities : (
        can(regex("^(/[^/]+/[^/]+)+$", v.data_factory_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_credential_user_managed_identities : (
        can(regex("^(/[^/]+/[^/]+)+$", v.identity_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_credential_user_managed_identities : (
        v.description == null || (length(v.description) > 0)
      )
    ])
    error_message = "must not be empty"
  }
}

