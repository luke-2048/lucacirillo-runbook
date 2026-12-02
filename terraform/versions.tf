terraform {
  required_version = ">=1.5"
  required_providers {
    vercel = {
      source  = "vercel/vercel"
      version = ">=4.8"
    }
  }
}

provider "vercel" {}
