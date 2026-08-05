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

  account_id  = "023e105f4ecef8ad9ca31a8372d0c353"
  bucket_name = "customer-downloads"
}
