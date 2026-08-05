# Cloudflare R2 bucket module

Terraform module that manages one Cloudflare R2 bucket and, optionally, custom domains and a CORS policy.

## Usage

```hcl
module "r2" {
  source  = "ganexcloud/r2-bucket/cloudflare"
  version = "~> 1.0"

  account_id     = "023e105f4ecef8ad9ca31a8372d0c353"
  bucket_name    = "customer-downloads"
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
```

The calling root module configures the Cloudflare provider. This child module intentionally has no `provider` block. Authentication can be supplied through `CLOUDFLARE_API_TOKEN`.

## Development

Use Terraform 1.3.0 or later. The repository includes `.terraform-version` for `tfswitch`; run `tfswitch` before `pre-commit run --all-files`.

## Behavior and limitations

- `custom_domains = {}` creates no custom-domain resources.
- `cors_rules = null` leaves CORS unmanaged; `cors_rules = []` manages an empty CORS configuration.
- `location` is a best-effort setting applied only when the bucket is first created.
- Lifecycle policies, bucket locks, event notifications, Sippy, and the managed `r2.dev` domain are outside this module's scope.
- See `examples/basic` and `examples/with-custom-domain-and-cors` for runnable consumer configurations after the first release.

## Documentation

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.3.0 |
| <a name="requirement_cloudflare"></a> [cloudflare](#requirement\_cloudflare) | ~> 5.22 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_cloudflare"></a> [cloudflare](#provider\_cloudflare) | 5.23.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [cloudflare_r2_bucket.this](https://registry.terraform.io/providers/cloudflare/cloudflare/latest/docs/resources/r2_bucket) | resource |
| [cloudflare_r2_bucket_cors.this](https://registry.terraform.io/providers/cloudflare/cloudflare/latest/docs/resources/r2_bucket_cors) | resource |
| [cloudflare_r2_custom_domain.this](https://registry.terraform.io/providers/cloudflare/cloudflare/latest/docs/resources/r2_custom_domain) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_account_id"></a> [account\_id](#input\_account\_id) | Cloudflare account identifier where the R2 bucket will be managed. | `string` | n/a | yes |
| <a name="input_bucket_name"></a> [bucket\_name](#input\_bucket\_name) | Name of the R2 bucket. | `string` | n/a | yes |
| <a name="input_cors_rules"></a> [cors\_rules](#input\_cors\_rules) | Optional R2 CORS rules. Use null to leave CORS unmanaged; provide a list to manage the bucket CORS configuration. | <pre>list(object({<br/>    allowed = object({<br/>      methods = list(string)<br/>      origins = list(string)<br/>      headers = optional(list(string))<br/>    })<br/>    id              = optional(string)<br/>    expose_headers  = optional(list(string))<br/>    max_age_seconds = optional(number)<br/>  }))</pre> | `null` | no |
| <a name="input_custom_domains"></a> [custom\_domains](#input\_custom\_domains) | Optional map of custom domains keyed by hostname. An empty map creates no custom domains. | <pre>map(object({<br/>    zone_id = string<br/>    enabled = optional(bool, true)<br/>    ciphers = optional(list(string))<br/>    min_tls = optional(string)<br/>  }))</pre> | `{}` | no |
| <a name="input_jurisdiction"></a> [jurisdiction](#input\_jurisdiction) | Optional jurisdiction where objects are guaranteed to be stored. | `string` | `null` | no |
| <a name="input_location"></a> [location](#input\_location) | Optional best-effort location hint used when the bucket is first created. | `string` | `null` | no |
| <a name="input_storage_class"></a> [storage\_class](#input\_storage\_class) | Optional default storage class for newly uploaded objects. | `string` | `null` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_bucket"></a> [bucket](#output\_bucket) | Created R2 bucket attributes. |
| <a name="output_cors_rules"></a> [cors\_rules](#output\_cors\_rules) | CORS rules managed by this module, or null when CORS management is disabled. |
| <a name="output_custom_domains"></a> [custom\_domains](#output\_custom\_domains) | Custom domains managed by this module, keyed by hostname. |
<!-- END_TF_DOCS -->
