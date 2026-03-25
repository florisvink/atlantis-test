terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 4.0.0"
    }
  }
}

provider "google" {
  project = "playground-floris-vink"
  region  = "europe-west4"
}

resource "google_storage_bucket" "test_bucket" {
  name     = "playground-floris-vink-terrraform-test"
  location = "europe-west4"
  force_destroy = true # Allows easy removal for testing
}