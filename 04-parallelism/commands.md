# Commands — Task 4: limit parallel operations

```sh
cd 04-parallelism
gcloud auth application-default login   # one time, if ADC is not configured
terraform init
terraform fmt
terraform validate
terraform plan -parallelism=1
terraform apply -parallelism=1
```

Compare with Terraform's default concurrency:

```sh
terraform plan
```

Clean up one operation at a time:

```sh
terraform destroy -parallelism=1
```
