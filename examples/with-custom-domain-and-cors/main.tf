terraform {
  required_version = ">= 1.3.0"

  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 5.22"
    }
  }
}

provider "cloudflare" {}

module "r2" {
  source  = "ganexcloud/r2-bucket/cloudflare"
  version = "~> 1.0"

  account_id    = "023e105f4ecef8ad9ca31a8372d0c353"
  bucket_name   = "customer-downloads"
  jurisdiction  = "default"
  location      = "enam"
  storage_class = "Standard"

  custom_domains = {
    "downloads.example.com" = {
      zone_id = "36ca64a6d92827b8a6b90be344bb1bfd"
      min_tls = "1.2"
    }
  }

  cors_rules = [{
    id = "allow-downloads"
    allowed = {
      methods = ["GET", "HEAD"]
      origins = ["https://www.example.com"]
    }
    expose_headers  = ["Content-Length", "ETag"]
    max_age_seconds = 3600
  }]
}
