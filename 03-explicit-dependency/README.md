# Scenario 3: explicit dependency

This GCP exercise creates one Ubuntu 24.04 Compute Engine VM and one Google Cloud
Storage bucket. The bucket has an explicit dependency on the VM, so Terraform
creates the VM first and creates the bucket after the VM resource has completed.

## Before you begin

- Install Terraform 1.5 or newer and the Google Cloud CLI (`gcloud`).
- Use the same project configured in `main.tf`, with billing enabled.
- Enable the Compute Engine API and Cloud Storage API.
- Authenticate for local development:

  ```sh
  gcloud auth application-default login
  ```

- Ensure your identity can create Compute Engine instances and storage buckets.

## Run the exercise

From this folder, run:

```sh
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

Review the plan, then type `yes` when prompted. The bucket name is based on the
project ID, which makes it project-specific; Cloud Storage bucket names are
unique across Google Cloud, so Terraform will report an error if that name is
already taken.

## What `depends_on` does

The bucket's `depends_on` references the VM resource. Terraform waits for the
VM creation operation to finish before it starts creating the bucket. This is a
resource dependency; it does not wait for Ubuntu to finish booting.

## Clean up

When finished, remove the resources created by this exercise:

```sh
terraform destroy
```

Review the destroy plan and type `yes` to confirm. These are real cloud
resources and may incur charges while they exist.
