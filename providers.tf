provider "google" {
  alias       = "tenant1"
  project     = "tentant-1"
  region      = "us-central1"
  zone        = "us-central1-a"
 
}

provider "google-beta" {
  alias       = "tenant1"
  project     = "tentant-1"
  region      = "us-central1"
  zone        = "us-central1-a"

}

provider "google" {
  alias       = "tenant2"
  project     = "tenant-2-474611"
  region      = "us-central1"
  zone        = "us-central1-a"

}

provider "google-beta" {
  alias       = "tenant2"
  project     = "tenant-2-474611"
  region      = "us-central1"
  zone        = "us-central1-a"

}


