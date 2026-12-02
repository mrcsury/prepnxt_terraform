# Scenario 7: debug a Terraform apply error

This exercise deliberately uses the invalid machine type `e2-micro-invalid` so
Terraform/GCP returns an error during instance creation. No VM should be created
from the failed request. After inspecting the error, correct the type to
`e2-micro` and apply successfully if you want to complete the VM exercise.

## Run with debug logging (Git Bash)

Authenticate with Application Default Credentials if needed:

```sh
gcloud auth application-default login
```

From this folder, initialize and enable debug logging:

```sh
terraform init
export TF_LOG=DEBUG
export TF_LOG_PATH=terraform-debug.txt
terraform plan
terraform apply
```

The apply is expected to fail because the machine type is intentionally invalid.
Terraform writes debug logs to `terraform-debug.txt`. Search for the useful
error context:

```sh
rg -i "error|machine type|invalid" terraform-debug.txt
```

`TF_LOG` controls log detail. `TF_LOG_PATH` saves the logs to a file. The log
file is ignored by Git; avoid sharing raw logs because they can contain request
and configuration details.

## Fix and finish

Change the machine type in `main.tf` from `e2-micro-invalid` to `e2-micro`, then
run:

```sh
terraform plan
terraform apply
```

Review the plan and type `yes` to create the VM. When finished:

```sh
terraform destroy
```

Unset the debug variables after the exercise:

```sh
unset TF_LOG TF_LOG_PATH
```

