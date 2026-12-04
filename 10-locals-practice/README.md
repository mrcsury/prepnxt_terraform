# Scenario 10: reuse names with Terraform locals

This exercise creates the same custom VPC, subnet, and VM as task 9. The resource
names are assembled in a `locals` block from one prefix, `prepnxt`:

- VPC: `prepnxt-custom-vpc`
- Subnet: `prepnxt-subnet`
- VM: `prepnxt-vm`

Change `local.resource_prefix` once to change all three names. The subnet CIDR
is still an input variable and is validated as an IPv4 CIDR range.

## Run the exercise

Authenticate with Application Default Credentials if needed:

```sh
gcloud auth application-default login
```

From this folder:

```sh
terraform init
terraform fmt
terraform validate
terraform plan
```

Review the names and resource dependencies in the plan. Task 10 uses the same
GCP resource names as task 9; if task 9 resources still exist, change the local
prefix to a unique value before applying, or destroy task 9 first.

## Clean up

After applying this exercise, run:

```sh
terraform destroy
```
