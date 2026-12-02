# Commands — Task 5: migrate state between local and GCS

Start with the local backend active in `additional.tf` and the GCS backend
commented in `main.tf`:

```sh
cd 05-gcs-remote-state
gcloud auth application-default login   # one time, if ADC is not configured
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

To migrate local state to GCS, manually comment out the local backend block in
`additional.tf` and uncomment the GCS backend block in `main.tf`, then run:

```sh
terraform init -migrate-state
terraform state list
terraform plan
```

Confirm the migration prompt. To migrate back, reverse the backend comments and
run:

```sh
terraform init -migrate-state
terraform state list
terraform plan
```

Only destroy after verifying the state and plan. The previous destroy run in
this exercise removed the bucket only; check whether the VM still exists in GCP.
