resource "proxmox_vm_qemy" "ubuntu_vm" {
  count = var.vm_count

  # VM configuration
  name = "${var.vm_name_prefix}-${count.index + 1}"
  target_node = var.proxmox_node
  vmid = 100 + count.index   # vm 101 102 103
  desc = "Debian vm created by Terraform on ${timestamp()}"

  # Clone from template
  clone = var.template_name
  full_clone = true

  # Start VM automatically after creation
  onboot = true
  startup = ""

  # Enable QEMU Guest Agent
  agent = 1

  # Hardware configuration
  cores = var.vm_cores
  sockets = 1
  cpu = "host"
  memory = var.vm_memory
  scsihw = "virtio-scsi-pci"

  # Boot Configuration
  bootdisk = "scsi0"
  boot = "order=scsi0"
  
  # Disk configuration
  disks {
    scsi {
      scsi0 {
        disk {
          size = var.vm_disk_size
          storage = "local"   # Change to your storage name
        }
      }
    }
  }
  
  network {
    model = "virtio"
    bridge = "vmbr0"
  }
  ipconfig0 = "ip=${var.network_subnet}.${var.vm_ip_start + count.index}/24,gw=${var.gateway_ip}"
  nameserver = var.dns_servers

  # Cloud-init settings (if template has cloud-init)
  # ciuser  = "admin"
  # cipassword = "changeme"  # Don't hardcode passwords!
  # sshkeys = file("~/.ssh/id_rsa.pub")

  # Lifecycle management
  lifecycle {
    ignore_changes = [
      network,    # Ignore network changes
    ]
  }

}


output "vm_details" {
  descrition = "Details of vm created"
  value = {
    for vm in proxmox_vm_qemu.ubuntu_vm :
      vm.name => {
        id = vm.vmid
        ip_address = vm.ipconfig0
        cores = vm.cores
        memory = vm.memory
      }
  }
}
 
output "vm_ip_addresses" {
  description = "ip addresses of vms"
  value = [
    for i in range(var.vm_count):
      "${var.network_subnet}.${var.vm_ip_start + 1}"
  ]
} 



