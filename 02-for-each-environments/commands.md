# Commands — Task 2: `for_each` environments

```sh
cd 02-for-each-environments
gcloud auth application-default login   # one time, if ADC is not configured
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
terraform output
```

To review the image change and lifecycle behavior, run `terraform plan` after
changing the image in `main.tf`. Review carefully: replacing a VM with the same
name may fail when `create_before_destroy` is enabled.

To remove only the test VM (destructive):

```sh
terraform destroy -target='google_compute_instance.environment["tst"]'
```

Clean up all remaining resources when finished:

```sh
terraform destroy
```
