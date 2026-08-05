variable "account_id" {
  description = "Cloudflare account identifier where the R2 bucket will be managed."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[0-9a-fA-F]{32}$", var.account_id))
    error_message = "The account_id must be a 32-character hexadecimal Cloudflare account ID."
  }
}

variable "bucket_name" {
  description = "Name of the R2 bucket."
  type        = string
  nullable    = false

  validation {
    condition     = length(var.bucket_name) >= 3 && length(var.bucket_name) <= 64
    error_message = "The bucket_name must contain between 3 and 64 characters."
  }
}

variable "jurisdiction" {
  description = "Optional jurisdiction where objects are guaranteed to be stored."
  type        = string
  default     = null

  validation {
    condition     = var.jurisdiction == null || contains(["default", "eu", "fedramp"], var.jurisdiction)
    error_message = "The jurisdiction must be one of: default, eu, fedramp."
  }
}

variable "location" {
  description = "Optional best-effort location hint used when the bucket is first created."
  type        = string
  default     = null

  validation {
    condition     = var.location == null || contains(["apac", "eeur", "enam", "weur", "wnam", "oc"], var.location)
    error_message = "The location must be one of: apac, eeur, enam, weur, wnam, oc."
  }
}

variable "storage_class" {
  description = "Optional default storage class for newly uploaded objects."
  type        = string
  default     = null

  validation {
    condition     = var.storage_class == null || contains(["Standard", "InfrequentAccess"], var.storage_class)
    error_message = "The storage_class must be one of: Standard, InfrequentAccess."
  }
}

variable "custom_domains" {
  description = "Optional map of custom domains keyed by hostname. An empty map creates no custom domains."
  type = map(object({
    zone_id = string
    enabled = optional(bool, true)
    ciphers = optional(list(string))
    min_tls = optional(string)
  }))
  default  = {}
  nullable = false

  validation {
    condition = alltrue([
      for domain, config in var.custom_domains :
      length(domain) > 0 && can(regex("^[0-9a-fA-F]{32}$", config.zone_id))
    ])
    error_message = "Each custom domain key must be non-empty and its zone_id must be a 32-character hexadecimal Cloudflare zone ID."
  }
}

variable "cors_rules" {
  description = "Optional R2 CORS rules. Use null to leave CORS unmanaged; provide a list to manage the bucket CORS configuration."
  type = list(object({
    allowed = object({
      methods = list(string)
      origins = list(string)
      headers = optional(list(string))
    })
    id              = optional(string)
    expose_headers  = optional(list(string))
    max_age_seconds = optional(number)
  }))
  default = null

  validation {
    condition = var.cors_rules == null ? true : alltrue([
      for rule in var.cors_rules :
      length(rule.allowed.methods) > 0 &&
      length(rule.allowed.origins) > 0
    ])
    error_message = "Each CORS rule must have at least one origin and one method."
  }
}
