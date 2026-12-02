# Commands — Task 7: Terraform debug logging

Run in Git Bash:

```sh
cd 07-terraform-debug
gcloud auth application-default login   # one time, if ADC is not configured
terraform init
export TF_LOG=DEBUG
export TF_LOG_PATH=terraform-debug.txt
terraform plan
terraform apply   # expected to fail while machine_type is e2-micro-invalid
rg -i "error|machine type|invalid" terraform-debug.txt
```

After examining the error, set `machine_type = "e2-micro"` in `main.tf` and run:

```sh
terraform plan
terraform apply
terraform destroy
unset TF_LOG TF_LOG_PATH
```
