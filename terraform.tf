terraform {
  backend "gcs" {
    bucket = "data-learning-path-gcs-tfstate-sbx"
    prefix = "test"
  }

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 5.41.0, < 6.0.0"
    }
  }
}

provider "google" {
  project  = var.project
  region = var.location
}