# Scenario 6: import and generate configuration for an existing GCP VM

This exercise uses a Terraform `import` block to discover the existing VM and
Terraform's configuration generator to create a starter resource block. The
VM from task 5 is named `remote-state-practice-vm` in `asia-south1-a`.

## Before you begin

- Confirm that the VM still exists in the configured project and zone:

  ```sh
  gcloud compute instances describe remote-state-practice-vm --project=project-5d14303c-195f-4cf8-8be --zone=asia-south1-a
  ```

- Authenticate with Application Default Credentials:

  ```sh
  gcloud auth application-default login
  ```

- This folder uses its own local state. Do not import a VM that is still managed
  by another active Terraform state.

## Generate the VM configuration

From this folder, run:

```sh
terraform init
terraform plan -generate-config-out=generated.tf
```

Terraform reads the VM using the import ID in `main.tf` and writes a starter
`google_compute_instance` resource block to `generated.tf`. This first command
creates configuration; it does not yet complete the import.

Review `generated.tf`. Terraform may include computed/default attributes; keep
the settings needed to describe the VM. The output path must not already exist.
If `generated.tf` already exists, choose another new filename in the command.

## Import into state

After reviewing the generated resource block, run:

```sh
terraform plan
terraform apply
```

Review the plan and confirm that it imports the VM without unexpected changes.
The import block records the existing VM in this folder's state; it does not
create a new VM. Check the result with:

```sh
terraform state list
terraform state show google_compute_instance.imported
```

Terraform's generated configuration is a starting point; verify the plan before
applying. See the [Terraform configuration generation guide](https://developer.hashicorp.com/terraform/language/import/generating-configuration)
and [Google provider import docs](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_instance#import).
