# Commands — Task 3: explicit dependency

```sh
cd 03-explicit-dependency
gcloud auth application-default login   # one time, if ADC is not configured
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
terraform output
```

Terraform creates the VM before the GCS bucket because of `depends_on`.

Clean up when finished:

```sh
terraform destroy
```
