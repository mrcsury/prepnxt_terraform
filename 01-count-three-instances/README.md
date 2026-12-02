# Scenario 1: create three GCP VM instances with count

This folder practices Terraform's `count` meta-argument by creating three small
Google Compute Engine VMs in `asia-south1-a`. Each VM gets a unique name from
`count.index` and boots from Ubuntu 24.04 LTS.

## Before you begin

- Install Terraform 1.5 or newer and the Google Cloud CLI (`gcloud`).
- Select a Google Cloud project with billing enabled and the Compute Engine API
  enabled.
- Authenticate for local development with Application Default Credentials:

  ```sh
  gcloud auth application-default login
  ```

- Make sure your identity has permission to create Compute Engine instances and
  use the default VPC network. Check your quotas and costs before applying.

## Run the exercise

From this folder, initialize the provider. The project ID, region, and zone are set in `main.tf`:

```sh
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

Review the plan, then type `yes` when Terraform prompts. To inspect outputs:

```sh
terraform output
```

## What `count` does

`count = 3` creates three instances from one resource block. Terraform addresses
them as `google_compute_instance.practice[0]`, `[1]`, and `[2]`. The expression
`count.index + 1` gives each VM a distinct name starting at `dev-instance-1`.

## Clean up

When finished, remove the resources created by this exercise:

```sh
terraform destroy
```

Review the destroy plan and type `yes` to confirm. These are real cloud
resources and may incur charges while they exist.



