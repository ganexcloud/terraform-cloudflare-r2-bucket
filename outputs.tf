output "bucket" {
  description = "Created R2 bucket attributes."
  value = {
    id            = cloudflare_r2_bucket.this.id
    name          = cloudflare_r2_bucket.this.name
    creation_date = cloudflare_r2_bucket.this.creation_date
    jurisdiction  = cloudflare_r2_bucket.this.jurisdiction
    location      = cloudflare_r2_bucket.this.location
    storage_class = cloudflare_r2_bucket.this.storage_class
  }
}

output "custom_domains" {
  description = "Custom domains managed by this module, keyed by hostname."
  value = {
    for domain, custom_domain in cloudflare_r2_custom_domain.this : domain => {
      enabled   = custom_domain.enabled
      status    = custom_domain.status
      zone_id   = custom_domain.zone_id
      zone_name = custom_domain.zone_name
    }
  }
}

output "cors_rules" {
  description = "CORS rules managed by this module, or null when CORS management is disabled."
  value       = try(cloudflare_r2_bucket_cors.this[0].rules, null)
}
