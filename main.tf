module "tenant1" {
  source = "github.com/rizwan2017/tmam-terraform-module//?ref=v1.0.2"
  providers = {
    google      = google.tenant1
    google-beta = google-beta.tenant1
  }
  project_id          = var.tenant_project_id
  region              = var.region
  zone                = var.zone
  tenant_name         = "tenant1"
  machine_type        = "e2-micro"
  disk_size_gb        = 10
  disk_type           = "pd-standard"
  network_cidr        = "11.0.0.0/16"
  subnet_cidr         = "11.0.0.0/24"
  kms_key_ring_name   = "tenant1-ring"
  kms_crypto_key_name = "tenant1-boot"
  enable_cmek         = true
}

# module "tenant2" {
#   source = "github.com/rizwan2017/tmam-terraform-module//?ref=v1.0.2"
#   providers = {
#     google      = google.tenant2
#     google-beta = google-beta.tenant2
#   }
#   project_id          = var.tenant_project_id_2
#   region              = var.region
#   zone                = var.zone
#   tenant_name         = "tenant2"
#   machine_type        = "e2-micro"
#   disk_size_gb        = 10
#   disk_type           = "pd-standard"
#   network_cidr        = "10.0.0.0/16"
#   subnet_cidr         = "10.0.0.0/24"
#   kms_key_ring_name   = "tenant2-ring"
#   kms_crypto_key_name = "tenant2-boot"
#   enable_cmek         = true
# }



