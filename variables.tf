variable "api_management_custom_domains" {
  description = <<EOT
Map of api_management_custom_domains, attributes below
Required:
    - api_management_id
Optional:
    - developer_portal (block):
        - certificate (optional)
        - certificate_password (optional)
        - host_name (required)
        - key_vault_certificate_id (optional)
        - negotiate_client_certificate (optional)
        - ssl_keyvault_identity_client_id (optional)
    - gateway (block):
        - certificate (optional)
        - certificate_password (optional)
        - default_ssl_binding (optional)
        - host_name (required)
        - key_vault_certificate_id (optional)
        - negotiate_client_certificate (optional)
        - ssl_keyvault_identity_client_id (optional)
    - management (block):
        - certificate (optional)
        - certificate_password (optional)
        - host_name (required)
        - key_vault_certificate_id (optional)
        - negotiate_client_certificate (optional)
        - ssl_keyvault_identity_client_id (optional)
    - portal (block):
        - certificate (optional)
        - certificate_password (optional)
        - host_name (required)
        - key_vault_certificate_id (optional)
        - negotiate_client_certificate (optional)
        - ssl_keyvault_identity_client_id (optional)
    - scm (block):
        - certificate (optional)
        - certificate_password (optional)
        - host_name (required)
        - key_vault_certificate_id (optional)
        - negotiate_client_certificate (optional)
        - ssl_keyvault_identity_client_id (optional)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    api_management_id = string
    developer_portal = optional(list(object({
      certificate                     = optional(string)
      certificate_password            = optional(string)
      host_name                       = string
      key_vault_certificate_id        = optional(string)
      negotiate_client_certificate    = optional(bool)
      ssl_keyvault_identity_client_id = optional(string)
    })))
    gateway = optional(list(object({
      certificate                     = optional(string)
      certificate_password            = optional(string)
      default_ssl_binding             = optional(bool)
      host_name                       = string
      key_vault_certificate_id        = optional(string)
      negotiate_client_certificate    = optional(bool)
      ssl_keyvault_identity_client_id = optional(string)
    })))
    management = optional(list(object({
      certificate                     = optional(string)
      certificate_password            = optional(string)
      host_name                       = string
      key_vault_certificate_id        = optional(string)
      negotiate_client_certificate    = optional(bool)
      ssl_keyvault_identity_client_id = optional(string)
    })))
    portal = optional(list(object({
      certificate                     = optional(string)
      certificate_password            = optional(string)
      host_name                       = string
      key_vault_certificate_id        = optional(string)
      negotiate_client_certificate    = optional(bool)
      ssl_keyvault_identity_client_id = optional(string)
    })))
    scm = optional(list(object({
      certificate                     = optional(string)
      certificate_password            = optional(string)
      host_name                       = string
      key_vault_certificate_id        = optional(string)
      negotiate_client_certificate    = optional(bool)
      ssl_keyvault_identity_client_id = optional(string)
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.api_management_custom_domains : (
        can(regex("^(/[^/]+/[^/]+)+$", v.api_management_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

