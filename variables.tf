variable "postgresql_flexible_server_virtual_endpoints" {
  description = <<EOT
Map of postgresql_flexible_server_virtual_endpoints, attributes below
Required:
    - name
    - replica_server_id
    - source_server_id
    - type
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name              = string
    replica_server_id = string
    source_server_id  = string
    type              = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.postgresql_flexible_server_virtual_endpoints : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.postgresql_flexible_server_virtual_endpoints : (
        can(regex("^(/[^/]+/[^/]+)+$", v.source_server_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.postgresql_flexible_server_virtual_endpoints : (
        can(regex("^(/[^/]+/[^/]+)+$", v.replica_server_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.postgresql_flexible_server_virtual_endpoints : (
        contains([for v in ["ReadWrite"] : lower(v)], lower(v.type))
      )
    ])
    error_message = "must be one of: \"ReadWrite\""
  }
}

