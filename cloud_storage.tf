#create storage buckets and their lifecycle

resource "google_storage_bucket" "bucket_magasin_cie_landing" {
  name          = "data-learning-path_magasin_cie_landing"
  location      = var.location
  storage_class = "STANDARD"

  # Après 30 jours → NEARLINE
  lifecycle_rule {
    condition {
      age            = 30
      matches_prefix = ["archive/"]
    }
    action {
      type          = "SetStorageClass"
      storage_class = "NEARLINE"
    }
  }
  # Après 90 jours → COLDLINE
  lifecycle_rule {
    condition {
      age            = 90
      matches_prefix = ["archive/"]
    }
    action {
      type          = "SetStorageClass"
      storage_class = "COLDLINE"
    }
  }
  # Après 365 jours → ARCHIVE
  lifecycle_rule {
    condition {
      age            = 365
      matches_prefix = ["archive/"]
    }
    action {
      type          = "SetStorageClass"
      storage_class = "ARCHIVE"
    }
  }
  # Après 1825 jours → DELETE
  lifecycle_rule {
    condition {
      age            = 1825
      matches_prefix = ["archive/"]
    }
    action {
      type = "Delete"
    }
  }

}

resource "google_storage_bucket" "bucket_magasin_cie_utils" {
  name     = "data-learning-path_magasin_cie_utils"
  location = var.location
}
