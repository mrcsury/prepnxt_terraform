# Commands — Task 6: import an existing VM and generate HCL

```sh
cd 06-import-existing-vm
gcloud auth application-default login   # one time, if ADC is not configured
terraform init
terraform plan -generate-config-out=generated.tf
```

The generation command is run once because `generated.tf` must not already
exist. Review the generated resource HCL, then continue:

```sh
terraform plan
terraform apply
terraform state list
terraform state show google_compute_instance.imported
```

Confirm the plan imports the VM without unexpected updates or replacement
before approving `terraform apply`.
