variable "web_app_hybrid_connections" {
  description = <<EOT
Map of web_app_hybrid_connections, attributes below
Required:
    - hostname
    - port
    - relay_id
    - web_app_id
Optional:
    - send_key_name
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    hostname      = string
    port          = number
    relay_id      = string
    web_app_id    = string
    send_key_name = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.web_app_hybrid_connections : (
        can(regex("^(/[^/]+/[^/]+)+$", v.relay_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.web_app_hybrid_connections : (
        length(v.hostname) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.web_app_hybrid_connections : (
        v.send_key_name == null || (length(v.send_key_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

