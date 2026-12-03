# Commands — Task 7: upgrade provider with existing resources

From Git Bash:

```sh
cd 07-terraform-debug
terraform version
terraform state pull > state-before-provider-upgrade.tfstate
terraform init -upgrade
terraform version
terraform plan
```

Review the plan. Do not apply changes unless you intend them. The state backup
and debug log are ignored by Git.

Optional debug logging:

```sh
export TF_LOG=DEBUG
export TF_LOG_PATH=terraform-debug.txt
terraform plan
grep -nEi 'Error:|\[ERROR\]|failed' terraform-debug.txt
unset TF_LOG TF_LOG_PATH
```

If the CLI is below the required version, upgrade it separately in PowerShell:

```powershell
winget upgrade Hashicorp.Terraform
```
