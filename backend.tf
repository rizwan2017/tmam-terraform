terraform {
  backend "gcs" {
    bucket = "rizwan-gcp-tf-state"
    prefix = "tmam-terraform/state"
  }
}