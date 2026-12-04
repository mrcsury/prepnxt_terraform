# Commands — Task 10: locals and CLI variable values

Run these from Git Bash at the repository root:

```sh
cd 10-locals-practice
gcloud auth application-default login   # one time, if ADC is not configured
terraform init
terraform fmt
terraform validate
terraform plan
```

## Pass an input variable from the CLI

`-var` overrides a declared Terraform input variable for that command. For
example, plan with a different subnet CIDR:

```sh
terraform plan -var="subnet_cidr=10.10.0.0/25"
```

Pass more than one variable by repeating `-var`:

```sh
terraform plan -var="project_id=YOUR_PROJECT_ID" -var="region=asia-south1" -var="subnet_cidr=10.10.0.0/25"
```

Pass the same override to apply if you choose to create the resources:

```sh
terraform apply -var="subnet_cidr=10.10.0.0/25"
```

Each command is separate, so a value passed to `plan` is not remembered by a
later `apply`; pass it again or save it in a `.tfvars` file.

## Test the CIDR validation with an invalid value

This deliberately invalid IPv4 prefix should trigger the variable validation
error. Run `plan` only; do not apply with an invalid CIDR:

```sh
terraform plan -var="subnet_cidr=10.10.0.0/33"
```

## Changing the local prefix

`local.resource_prefix` is a local value, not an input variable, so you cannot
override it with `-var`. Edit it in `main.tf` to change the VPC, subnet, and VM
names together. Review the plan after changing it.

Task 10 starts with the same GCP resource names as task 9. Before applying,
ensure those names are not already in use by task 9; change the prefix to a
unique value or destroy task 9 first.

## Clean up

After applying, remove the resources with:

```sh
terraform destroy
```
