# Commands — Task 1: `count` creates 3 VMs

Run in Git Bash from the repository root:

```sh
cd 01-count-three-instances
gcloud auth application-default login   # one time, if ADC is not configured
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
terraform output
```

Clean up when finished:

```sh
terraform destroy
```
