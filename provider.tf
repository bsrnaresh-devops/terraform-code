terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "7.26.0"
    }
  }
}

provider "google" {
  project     = "global-standard-415310"
  region      = "us-east5"
  zone        = "us-east5-a"
  credentials = "./keys.json"
}