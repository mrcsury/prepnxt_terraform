# Scenario 2: create environment VMs with for_each

This exercise creates three Ubuntu 24.04 LTS (image family `ubuntu-2404-lts-amd64`) Compute Engine VMs, one each for
`dev`, `tst`, and `prod`, in `asia-south1-a`.

## Run the exercise

Authenticate with Application Default Credentials if you have not already:

```sh
gcloud auth application-default login
```

From this folder, run:

```sh
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

Review the plan and type `yes` when prompted. The project ID, region, and zone
are set in `main.tf`. To see the names Terraform created:

```sh
terraform output
```

## What `create_before_destroy` does

The lifecycle rule in `main.tf` asks Terraform to create a replacement VM before destroying the old one when a change requires replacement. Changing the Ubuntu image from 22.04 to 24.04 is the practice change for this scenario. The replacement uses the same VM name, so GCP may reject a create-first replacement because the old VM still owns that name. Check the plan before applying.

## What `for_each` does

`for_each = toset(["dev", "tst", "prod"])` creates one VM for each set item.
Terraform addresses them with stable keys, such as
`google_compute_instance.environment["dev"]`.

## Clean up

When finished, run:

```sh
terraform destroy
```

Review the destroy plan and type `yes` to confirm. These are real cloud
resources and may incur charges while they exist.



