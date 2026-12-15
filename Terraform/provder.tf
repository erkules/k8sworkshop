# terraform init initialiert/installiert den Provider

# https://registry.terraform.io/providers/hashicorp/kubernetes/latest/docs

terraform {
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "3.2.1"
    }
  }
}

# Konfiguration des providers
provider "kubernetes" {
  config_path    = "~/.kube/config"
}
