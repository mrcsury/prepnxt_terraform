# Scenario 4: limit Terraform parallelism

This exercise creates three independent Ubuntu 24.04 Compute Engine VMs. Use
Terraform's `-parallelism` option to limit how many resource operations it runs
at once.

## Run the exercise

Authenticate with Application Default Credentials if needed:

```sh
gcloud auth application-default login
```

From this folder, initialize and review the plan:

```sh
terraform init
terraform fmt
terraform validate
terraform plan -parallelism=1
```

Apply with one resource operation at a time:

```sh
terraform apply -parallelism=1
```

Review the plan and type `yes` when prompted. Compare with the default by
running `terraform plan` (default parallelism is 10). The option limits
concurrent Terraform operations; it does not limit VM size or guarantee that
Google Cloud has spare quota or capacity.

## Clean up

```sh
terraform destroy -parallelism=1
```

Review the destroy plan and type `yes` to confirm. These are real cloud
resources and may incur charges while they exist.
