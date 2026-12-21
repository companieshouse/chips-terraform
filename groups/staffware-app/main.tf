# ------------------------------------------------------------------------------
# Providers
# ------------------------------------------------------------------------------
terraform {
  required_version = ">= 0.13, < 0.14"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "3.76.1"
    }
    vault = {
      source  = "hashicorp/vault"
      version = "5.14.0"
    }
    null = {
      source  = "hashicorp/null"
      version = "3.3.2"
    }
    template = {
      source  = "hashicorp/template"
      version = "2.2.0"
    }
  }
  backend "s3" {}
}

provider "aws" {
  region = var.aws_region
}

provider "vault" {
  auth_login {
    path = "auth/userpass/login/${var.vault_username}"
    parameters = {
      password = var.vault_password
    }
  }
}
