# Scenario 5: migrate Terraform state between local and GCS

This exercise creates one Ubuntu 24.04 Compute Engine VM and a Google Cloud
Storage bucket. It practices moving the same Terraform state from local storage
to GCS and back to local storage.

## Before you begin

- Install Terraform 1.5 or newer and the Google Cloud CLI (`gcloud`).
- Use the project ID set in `main.tf`, with billing enabled.
- Enable the Compute Engine API and Cloud Storage API.
- Authenticate with Application Default Credentials:

  ```sh
  gcloud auth application-default login
  ```

- Your identity needs permission to create VMs and buckets, and to read/write
  objects in the bucket.

## Stage 1: create the VM and bucket with local state

The local backend is active in `additional.tf`. From this folder, run:

```sh
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

Review the plan and type `yes` when prompted. Terraform stores state locally in
`terraform.tfstate`.

The bucket name is globally unique. If it is already taken, change the bucket
name in the resource in `main.tf` and in the commented GCS backend block there.

## Stage 2: migrate state to GCS

1. Comment out the `backend "local"` block in `additional.tf`.
2. Uncomment the `backend "gcs"` block in `main.tf`.
3. From this folder, run:

   ```sh
   terraform init -migrate-state
   ```

4. Confirm the prompt to copy the existing state to GCS.
5. Check that the VM and bucket remain tracked with `terraform state list` and
   that `terraform plan` shows no unexpected changes.

The GCS backend stores the default workspace state under
`task5/terraform/state/default.tfstate`. Bucket versioning is enabled to help
recover previous state versions.

## State locking

There is no separate Terraform resource or manual lock-file step. Terraform locks
state automatically during operations that need a lock. The local backend uses
the local system's locking mechanism, and the GCS backend supports state locking
in the bucket. The lock is temporary while the operation runs; it is released
when Terraform finishes. Avoid using `-lock=false` during normal operations.
## Stage 3: migrate state back to local

To switch back after the GCS migration:

1. Comment out the `backend "gcs"` block in `main.tf`.
2. Uncomment the `backend "local"` block in `additional.tf`.
3. Run `terraform init -migrate-state` and confirm the state copy back to local.
4. Run `terraform state list` and `terraform plan` to verify state and resources.

The local state file is `terraform.tfstate` in this folder.

## Clean up

Only after state is local, run `terraform destroy` and review the plan before
confirming. The practice bucket uses `force_destroy = true`, which deletes
objects in the bucket. Do not destroy the bucket while it is the active backend,
and do not use `force_destroy` on buckets containing data you need to keep.

