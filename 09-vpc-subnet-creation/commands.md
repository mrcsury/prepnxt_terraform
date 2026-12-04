# Commands — Task 9: create a VPC, subnet, and VM

From Git Bash at the repository root:

```sh
cd 09-vpc-subnet-creation
gcloud auth application-default login   # one time, if ADC is not configured
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
terraform output
```

Review the plan before confirming `terraform apply`. The configuration creates
VPC `prepnxt-custom-vpc`, subnet `prepnxt-subnet` (`10.10.0.0/24`), and VM
`prepnxt-vm` in zone `asia-south1-a`. The VM's network interface references the
new subnet, so Terraform creates the VPC and subnet before the VM.

To try a different subnet CIDR in the plan:

```sh
terraform plan -var="subnet_cidr=10.20.0.0/24"
```

Clean up all three resources when finished:

```sh
terraform destroy
```
