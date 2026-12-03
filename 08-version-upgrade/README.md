# Scenario 8: upgrade Terraform and the Google provider

This exercise checks the Terraform CLI version, selects the latest allowed
Google provider version, and creates one Ubuntu 24.04 Compute Engine VM.
At the time this exercise was written, Terraform CLI 1.17.2 and Google provider
8.12.0 were the latest releases.

## 1. Upgrade/check the Terraform CLI

The `required_version` constraint requires Terraform 1.17.2 or later, below
2.0.0. Terraform configuration does not install or upgrade the CLI itself.
Check the installed version:

```sh
terraform version
```

If it is below 1.17.2, update Terraform using your installation method. For a
Windows WinGet installation, run this in PowerShell:

```powershell
winget upgrade Hashicorp.Terraform
```

Open a new terminal and check `terraform version` again.

## 2. Upgrade the Google provider

Authenticate with Application Default Credentials if needed:

```sh
gcloud auth application-default login
```

From this folder, install or upgrade the provider permitted by `~> 8.12`:

```sh
terraform init -upgrade
terraform version
```

`~> 8.12` allows provider versions from 8.12.0 up to (but not including) 9.0.0.
The lock file records the exact selected version. Review and commit
`.terraform.lock.hcl` so future installs use the same selection until you
upgrade again.

## 3. Create one VM

```sh
terraform fmt
terraform validate
terraform plan
terraform apply
terraform output
```

Review the plan and type `yes` when prompted. This creates a real GCP VM and may
incur charges.

## Clean up

```sh
terraform destroy
```

Review the destroy plan and type `yes` to confirm.
