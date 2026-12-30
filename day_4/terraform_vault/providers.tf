terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }

    vault = {
      source  = "hashicorp/vault"
    }
  }
}

provider "aws" {
  region = "ap-southeast-2"
}

provider "vault" {
  address = "http://15.135.164.98:8200"
  skip_child_token = true

  auth_login {
    path = "auth/approle/login"
    parameters = {
      role_id   = "440a74fc-2cfa-3242-2a46-f8a26c5a6875"
      secret_id = "0b74c32e-4aad-1662-c21a-cbde1b73b69b"
    }
  }
}

data "vault_kv_secret_v2" "ec2" {
  mount = "secret"
  name  = "ec2"
}