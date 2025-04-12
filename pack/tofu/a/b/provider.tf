terraform {
  required_providers {
    apstra = {
      source  = "Juniper/apstra"
      version = "0.77.0"
    }
  }
}

provider "apstra" {}