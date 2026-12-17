variable "proxmox_api_url" {
  description = "The url of proxmox"
  type = string
}

variable "pm_api_token_id" {
  description = "Api Token Id"
  type  = string
}

variable "pm_api_token_secret" {
  description = "Api Token Secret"
  type  = string
  sensitive = true      # prevents secrest from appearing in logs
}

variable "proxmox_node" {
  description = "Proxmox node"
  type = string
  default = "pve"
}

variable "template_name" {
  description = "Name of the vm template"
  type = string
}


variable "vm_count" {
  description = "number of vm to create"
  type = number
  default = 1
  validation {
    condition = var.vm_count > 0 && var.vm_count <=10
    error_message = "vm count must be between 1 and 10"
  }
}

variable "vm_name_prefix" {
  description = "prefix for vm names"
  type = string
  default = "ubuntu-server"
}

variable "vm_core" {
  description = "number of cpu cores for vm"
  type = number 
  default = 1 
}

variable "vm_memory" {
  description = "memory in Mb of vm"
  type = number 
  default = 2048  
}


variable "vm_disk_size" {
  description = "Disk size"
  type = string 
  default = "32gb"
}

variable "network_subnet" {
  description = "Network subnet"
  type = string 
  default = "192.168.1" 
}


variable "vm_ip_start" {
  description = "start ip"
  type = number 
  default = 100 
}


variable "gateway_ip" {
  description = "Gateway IP address"
  type = string 
}


variable "dns_servers" {
  description = "DNS servers"
  type = string
  default = "8.8.8.8,8.8.4.4" 
}

