# Scenario 9: create a VPC, subnet, and VM

This exercise creates a custom mode Google Cloud VPC, one subnet, and one small
Ubuntu 24.04 Compute Engine VM attached to that subnet. The subnet uses the
IPv4 range `10.10.0.0/24` by default. The VM is named `prepnxt-vm` and uses zone
`asia-south1-a`.

## Configure and create

Authenticate with Application Default Credentials if needed:

```sh
gcloud auth application-default login
```

From this folder, initialize Terraform and review the plan:

```sh
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
terraform output
```

The VM's network interface references `google_compute_subnetwork.subnet`, so
Terraform creates the VPC and subnet before the VM. You can override the defaults
without editing the configuration:

```sh
terraform plan -var="project_id=YOUR_PROJECT_ID" -var="region=asia-south1" -var="subnet_cidr=10.20.0.0/24"
```

Review the plan and type `yes` when prompted. These resources may incur cloud
charges.

## Clean up

```sh
terraform destroy
```

Review the destroy plan and type `yes` to confirm.
