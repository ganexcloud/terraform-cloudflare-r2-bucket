locals {
  optional_resource_jurisdiction = var.jurisdiction == "default" ? null : var.jurisdiction
}

resource "cloudflare_r2_bucket" "this" {
  account_id    = var.account_id
  name          = var.bucket_name
  jurisdiction  = var.jurisdiction
  location      = var.location
  storage_class = var.storage_class
}

resource "cloudflare_r2_custom_domain" "this" {
  for_each = var.custom_domains

  account_id   = var.account_id
  bucket_name  = cloudflare_r2_bucket.this.name
  jurisdiction = local.optional_resource_jurisdiction

  domain  = each.key
  zone_id = each.value.zone_id
  enabled = each.value.enabled
  ciphers = each.value.ciphers
  min_tls = each.value.min_tls
}

resource "cloudflare_r2_bucket_cors" "this" {
  count = var.cors_rules == null ? 0 : 1

  account_id   = var.account_id
  bucket_name  = cloudflare_r2_bucket.this.name
  jurisdiction = local.optional_resource_jurisdiction
  rules        = var.cors_rules
}
