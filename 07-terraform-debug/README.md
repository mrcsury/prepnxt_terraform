# Scenario 7: upgrade versions and check existing infrastructure

This task upgrades the Google provider selection for the resources in this
folder and checks whether the newer provider changes Terraform's plan. The
Terraform CLI was reported as v1.17.2; the configuration requires v1.17.2 or
newer (below v2.0.0). The Google provider constraint is `~> 8.12`.

## Check and upgrade versions

The Terraform CLI and Google provider are upgraded separately. If your CLI is
below v1.17.2, upgrade it using your installation method. For a Windows WinGet
installation, run in PowerShell:

```powershell
winget upgrade Hashicorp.Terraform
```

From this folder in Git Bash, inspect the current versions and back up the
current state before changing the provider selection:

```sh
terraform version
terraform state pull > state-before-provider-upgrade.tfstate
terraform init -upgrade
terraform version
```

`terraform init -upgrade` selects the newest provider allowed by `~> 8.12` and
updates `.terraform.lock.hcl`. Keep the lock file so later runs use the same
provider version.

## Compare the plan

Run:

```sh
terraform plan
```

Review the proposed actions against the state before upgrading. A provider
upgrade does not itself modify cloud resources; `plan` reports any changes
Terraform would make if applied. Do not apply a replacement or update unless
you intend it.

The debug log showed the VM is already in state, while the bucket creation
failed because the project requires uniform bucket-level access. The bucket is
therefore still absent from state and may appear as a create action in the plan.

## Debug logging (optional)

To capture logs for another plan:

```sh
export TF_LOG=DEBUG
export TF_LOG_PATH=terraform-debug.txt
terraform plan
```

Search the log with Git Bash `grep` if `rg` is not installed:

```sh
grep -nEi 'Error:|\[ERROR\]|failed' terraform-debug.txt
```

Turn logging off when done:

```sh
unset TF_LOG TF_LOG_PATH
```

State and debug logs can contain sensitive information; keep the backup and log
files out of version control.
