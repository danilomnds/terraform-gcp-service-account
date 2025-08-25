# Module - Google Service Account
[![COE](https://img.shields.io/badge/Created%20By-CCoE-blue)]()[![HCL](https://img.shields.io/badge/language-HCL-blueviolet)](https://www.terraform.io/)[![GCP](https://img.shields.io/badge/provider-GCP-green)](https://registry.terraform.io/providers/hashicorp/google/latest)

Module developed to standardize the creation of service accounts.

## Compatibility Matrix

| Module Version | Terraform Version | Google Version     |
|----------------|-------------------| ------------------ |
| v1.0.0         | v1.13.0           | 6.49.2             |

## Specifying a version

To avoid that your code get the latest module version, you can define the `?ref=***` in the URL to point to a specific version.
Note: The `?ref=***` refers a tag on the git module repo.

## Use Case
```hcl
module "sa" {    
  source = "git::https://github.com/danilomnds/terraform-gcp-service-account?ref=v1.0.0"
  account_id = "service account name without domain"
  project = "project_id"
  display_name = "usually the same account_id value"
  description = "mandatory, pls add the XTTS service request number"  
}
output "account_id" {
  value = module.sa.account_id
}
```

## Input variables

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| account_id | The account id that is used to generate the service account email address and a stable unique id | `string` | n/a | `Yes` |
| display_name | The display name for the service account | `string` | n/a | No |
| description |  A text description of the service account | `string` | n/a | `Yes` |
| disabled |  Whether a service account is disabled or not | `bool` | `false` | No |
| project | The ID of the project that the service account will be created in | `string` | n/a | `Yes` |
| create_ignore_already_exists | If set to true, skip service account creation if a service account with the same email already exists | `bool` | `false` | No |

## Output variables

| Name | Description |
|------|-------------|
| account_id | service account id  |

## Documentation
Google Service Account: <br>
[https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/google_service_account](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/google_service_account)