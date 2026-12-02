# Scenario 5: migrate Terraform state to a GCS bucket

This exercise creates one Ubuntu 24.04 Compute Engine VM and a Google Cloud
Storage bucket. First Terraform stores state locally. After the bucket exists,
you enable the GCS backend and migrate that state into the bucket.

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

## Stage 1: create the VM and bucket using local state

Leave the `backend "gcs"` block commented out in `main.tf`. From this folder run:

```sh
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

Review the plan and type `yes` when prompted. Terraform creates both resources
and writes their state to the local `terraform.tfstate` file.

The bucket name is globally unique in Cloud Storage. If it is already taken,
change the name in both the `google_storage_bucket.terraform_state` resource and
the backend block before continuing.

## Stage 2: migrate the state to GCS

After the bucket has been created:

1. Uncomment the `backend "gcs"` block in `main.tf`.
2. Confirm its bucket name matches the bucket Terraform created.
3. Run the migration command from this folder:

   ```sh
   terraform init -migrate-state
   ```

4. Confirm Terraform's prompt to copy the existing local state to GCS.
5. Run `terraform plan` and `terraform state list` to confirm the resources are
   still tracked and there are no unexpected changes.

The `prefix` sets the object path for the state in the bucket. Bucket versioning
is enabled to help recover previous state versions.

## Clean up

Do not destroy the bucket while Terraform is using it as the active backend.
First migrate state back to local:

1. Comment out the `backend "gcs"` block.
2. Run `terraform init -migrate-state` and confirm the migration.
3. Run `terraform destroy` and review the plan before confirming.

The bucket has `force_destroy = true` for this practice exercise. After the state
is local, Terraform can remove the bucket and its state objects as part of the
destroy operation. Do not use `force_destroy` on a bucket containing data you
need to keep.

