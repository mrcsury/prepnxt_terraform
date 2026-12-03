# Commands — Task 8: upgrade versions and create one VM

```sh
cd 08-version-upgrade
terraform version
gcloud auth application-default login   # one time, if ADC is not configured
terraform init -upgrade
terraform version
terraform fmt
terraform validate
terraform plan
terraform apply
terraform output
```

Review the plan before applying. Clean up when finished:

```sh
terraform destroy
```

On Windows, upgrade the Terraform CLI separately in PowerShell with
`winget upgrade Hashicorp.Terraform`; `terraform init -upgrade` upgrades the
provider, not the CLI.
