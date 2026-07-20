resource "google_compute_instance" "vm_terraform" {
  name         = "terraform-instance"
  machine_type = "t2d-standard-1"
  zone         = "us-east5-a"

  boot_disk {
    initialize_params {
      # Ubuntu 22.04 LTS image
      image = "ubuntu-os-cloud/ubuntu-2204-lts"
      labels = {
        my_label = "value"
      }
    }
  }

  # Attach to default VPC
  network_interface {
    network = "default"

  }
}

resource "google_compute_instance" "vm_terraform1" {
  name         = "terraform-instance1"
  machine_type = "t2d-standard-1"
  zone         = "us-east5-a"

  boot_disk {
    initialize_params {
      # Ubuntu 22.04 LTS image
      image = "ubuntu-os-cloud/ubuntu-2204-lts"
      labels = {
        my_label = "value"
      }
    }
  }

  # Attach to default VPC
  network_interface {
    network = "default"

  }
}

# bucket resouce block
resource "google_storage_bucket" "my_bucket" {
  name     = "my-terraform-gcp-bucket-12345"
  location = "US"

  uniform_bucket_level_access = true

  versioning {
    enabled = true
  }
}
