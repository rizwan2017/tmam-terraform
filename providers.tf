provider "google" {
  alias   = "tenant1"
  project = var.tenant_project_id
  region  = var.region
  zone    = var.zone

}

provider "google-beta" {
  alias   = "tenant1"
  project = var.tenant_project_id
  region  = var.region
  zone    = var.zone

}

provider "google" {
  alias   = "tenant2"
  project = var.tenant_project_id_2
  region  = var.region
  zone    = var.zone

}

provider "google-beta" {
  alias   = "tenant2"
  project = var.tenant_project_id_2
  region  = var.region
  zone    = var.zone

}


