terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.123"
    }
  }
}

provider "proxmox" {
  endpoint  = "https://100.92.8.113:8006/api2/json"
  api_token = "terraform-api@pam!terraform=1e459974-d917-47bf-a159-dc2a3a8dc7cf"
  insecure  = true # Set to false if using a valid SSL certificate
}

resource "proxmox_cloned_vm" "new_vm" {
  node_name = "pve" # Replace with your exact Proxmox node name
  name      = "srv15"
  id        = 115   # Optional: omit to let Proxmox assign the next free ID

  clone = {
    source_vm_id = 114  # Your template ID (srv14)
    full         = true # Creates an independent full clone
  }

  # Optional overrides (remove if you want to keep template defaults)
  cpu = {
    cores = 1 
  }

  memory = {
    size = 2048
  }
}

output "created_vm_id" {
  value = proxmox_cloned_vm.new_vm.id
}

