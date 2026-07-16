# Module - Google Service Account
[![COE](https://img.shields.io/badge/Created%20By-CCoE-blue)]()[![HCL](https://img.shields.io/badge/language-HCL-blueviolet)](https://www.terraform.io/)[![GCP](https://img.shields.io/badge/provider-GCP-green)](https://registry.terraform.io/providers/hashicorp/google/latest)

Module developed to standardize the creation of service accounts.

## Compatibility Matrix

| Module Version | Terraform Version | Google Provider Version |
|----------------|-------------------|-------------------------|
| v1.0.0         | v1.13.0           | 6.49.2                  |
| v1.1.0         | >= 1.15.8         | >= 7.40.0               |

## Release Notes

| Module Version | Note |
|----------------|------|
| v1.0.0         | Initial version |
| v1.1.0         | Added optional Service Account Viewer, Key Admin, and Token Creator RBAC resources, introduced deletion policy support, and upgraded Terraform and Google provider constraints. |

## Specifying a version

To avoid that your code gets the latest module version, you can define the `?ref=***` in the URL to point to a specific version.
Note: The `?ref=***` refers to a tag on the git module repo.

## Use Case
```hcl
module "sa" {    
  source       = "git::https://github.com/danilomnds/terraform-gcp-service-account?ref=v1.1.0"
  account_id   = "service-account-name"
  project      = "project_id"
  display_name = "usually the same account_id value"
  description  = "mandatory, pls add the XTTS service request number"  
}
output "account_id" {
  value = module.sa.account_id
}
```

## Use Case with RBAC
```hcl
module "sa" {    
  source               = "git::https://github.com/danilomnds/terraform-gcp-service-account?ref=v1.1.0"
  account_id           = "service-account-name"
  project              = "project_id"
  display_name         = "usually the same account_id value"
  description          = "Service Request number"

  members              = ["group:GRP_GCP-SYSTEM-PRD@yourdomain.com.br"]
  key_admin_role       = true
  key_admin_members    = ["user:admin@yourdomain.com.br"]
  token_creator_role   = true
  token_creator_members = ["serviceAccount:other-sa@project-id.iam.gserviceaccount.com"]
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
| deletion_policy | Policy for handling service account deletion | `string` | `DELETE` | No |
| members | List of members (users/groups) who will be granted the Service Account Viewer role | `list(string)` | `[]` | No |
| key_admin_role | Whether to grant the Service Account Key Admin role to the provided `key_admin_members` | `bool` | `false` | No |
| key_admin_members | List of members (users/groups) who will be granted the Service Account Key Admin role | `list(string)` | `[]` | No |
| token_creator_role | Whether to grant the Service Account Token Creator role to the provided `token_creator_members` | `bool` | `false` | No |
| token_creator_members | List of members (users/groups) who will be granted the Service Account Token Creator role | `list(string)` | `[]` | No |

## Output variables

| Name | Description |
|------|-------------|
| account_id | service account id  |

## Documentation
Google Service Account: <br>
[https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/google_service_account](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/google_service_account)