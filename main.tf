terraform {
  required_providers {
    local = {
      source = "hashicorp/local"
    }
  }
}

resource "local_file" "testfile" {
  filename = "a1.txt"
    content  = "File created using Jenkins Terraform integration"
}
