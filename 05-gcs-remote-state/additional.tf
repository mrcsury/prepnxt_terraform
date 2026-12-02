terraform {
  # Active backend for this stage: store state in this folder locally.
  # To migrate to GCS, comment out this block and enable the GCS block in main.tf.
  backend "local" {
    path = "terraform.tfstate"
  }
}
