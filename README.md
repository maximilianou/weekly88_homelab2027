# My HomeLab 2027 



[TODO] 
- github     - github.com/maximilianou/weekly88_homelab2027
- Herdr.dev  - TUI
- Proxmox  
  - vm template
  - Proxmox API TOKEN 
- Terraform
- Ansible 
- Kubernetes - k3s
- n8n 
- Forgejo
- Backup Recovery
- Vaul Secret
- DB - Postgresql -  Recovery Backup


---
[DONE]


---


---
- Proxmox e Terraform
  - Reference: https://patrickpriestley.com/blog/automate-proxmox-with-terraform/
  - Proxmox API KEY
    - API User
      - proxmox dashboard - pve.nb.simpledoers.work
        - Datacenter -> Premissions -> User
          usr: terraform-api
          reaml: pam ( Proxmos VE Authentication server )
          full user: terraform-api
          password: blank
          Groups: automation
    - API TOKEN 
      - proxmox dashboard - pve.nb.simpledoers.work
Token ID: terraform-api@pve!terraform
Secret: *** 
    - Grant permissions to API TOKEN
      - Datacenter -> Permissions -> Add -> API Token Permissions
        path: /
        usr: terraform-api@pve!terraform 
        role: Administrator
        Propagate: Check OK
      - Datacenter -> Permissions -> Add -> API User Permissions
        path: /
        usr: terraform-api@pve
        role: Administrator
        Propagate: Check OK
     - Verify permissions


[TODO] Verify the proxmox token

```sh
export PROXMOX_API_URL="https://192.168.1.100:8006/api2/json"
export PROXMOX_TOKEN_ID="terraform-api@pve!terraform"
export PROXMOX_SECRET="12345678-abcd-1234-abcd-123456789abc"

# Test API access
curl -k -H "Authorization: PVEAPIToken=${PROXMOX_TOKEN_ID}=${PROXMOX_SECRET}" "${PROXMOX_API_URL}/version"

```



---
- Proxmox
  - vm template
    - srv13.netbird.selfhosted
  - vm template for proxmox 
    - Reference: https://patrickpriestley.com/blog/how-to-create-proxmox-template/
    - vm clean for the template
```sh
rm -f /etc/ssh/ssh_host_*
truncate -s 0 /etc/machine-id
history -c
cat /dev/null > ~/.bash_history
rm -rf /tmp/*
rm -rf /var/tmp/*
```
    - vm update software
```sh
apt -y update && apt -y upgrade && apt -y autoremove
apt install -y qemu-guest-agent cloud-init
systemctl enable qemu-guest-agent
systemctl start qemu-guest-agent
```

    - vm shutdown 
```sh
shutdown -h now
```

    - vm Create template over Proxmox Web UI
      - pve.nb.simpeldoers.work


[TODO] Configure the vm new instance

      - configure machine id
```
# Regenerate SSH host keys
sudo dpkg-reconfigure openssh-server

# Generate new machine ID
sudo systemd-machine-id-setup

# Verify new machine ID was created
cat /etc/machine-id

```
      - configure network settings
```sh
/etc/netplan/00-installer-config.yaml
```

```yaml
network:
  version: 2
  ethernets:
    ens18:
      addresses:
        - 192.168.1.101/24
      routes:
        - to: default
          via: 192.168.1.1
      nameservers:
        addresses:
          - 8.8.8.8
          - 8.8.4.4

```






---

- server  
 - Fujitsu q920 16gb ram

 - PROXMOX update pve (proxmox 9.3.1)
   - 192.168.1.100

 - LINUX update srv11, srv12, srv13, srv21 ( debian 13 trixie )
   - srv11 192.168.1.111 (4gb ram)
   - srv12 192.168.1.111 (4gb ram)
   - srv13 192.168.1.111 (4gb ram)
   - srv21 192.168.1.111 (4gb ram)
```sh
apt -y update && apt -y upgrade && apt -y autoremove 
```

 - VPN netbird connect every server ( up to define a different access strategy )
```sh
curl -fsSL https://pkgs.netbird.io/install.sh | sh 
```
```sh
netbird up --management-url https://nb.simpledoers.work --allow-server-ssh --no-browser --log-level debug --setup-key $VPN_SETUP_KEY 
```

- Thinkpad T14  64gb ram ( linux debian 13 trixie )
- Thinkpad T480 32gb ram ( linux debian 13 trixie )

- development virtual machine  ( ubuntu 26 )
  - KVM - Virt Manager 
    - LINUX VM desk01, desk03 
```sh 
apt -y update && apt -y upgrade && apt -y autoremove 
```
```sh
netbird up --management-url https://nb.simpledoers.work --allow-server-ssh --no-browser --log-level debug --setup-key $VPN_SETUP_KEY 
```


- Homelable srv21 ( dev01@srv21.netbird.selfhosted )
  - https://homelable.nb.simpledoers.work/
  - VPN Netbird Reverse Proxy
  - https://homelable.net/
```sh
curl -fsSL https://raw.githubusercontent.com/Pouzor/homelable/main/install.sh | bash
cd homelable && docker compose up -d 
```
  - docker 
  - docker-compose.yml
```yml
    ports:
      0.0.0.0:3000:80 
```

- Kubernetes
  - k3s
```
curl -fsSL https://get.k3s.io | sh -
```

```
root@srv21:~# curl -fsSL https://get.k3s.io | K3S_KUBECONFIG_MODE="644"  sh -
```

- Kubernetes install server, node-1, node-2, node-3

NODE_TOKEN on the server
```sh
cat /var/lib/rancher/k3s/server/node-token
```

  - Agent - node

```sh
curl -fsSL https://get.k3s.io | K3S_URL=https://srv21:6443 K3S_TOKEN=$K3S_TOKEN sh -
root@srv11:~# curl -fsSL https://get.k3s.io | K3S_URL=https://srv21:6443 K3S_TOKEN=$K3S_TOKEN K3S_KUBECONFIG_MODE="644" sh -
```

- Herdr - 
  - We can access from this terminal multiplexer so facilitate access over command line

```sh
curl -fsSL https://herdr.dev/install.sh | sh -
```
  - ~/.local/bin if it is not into the PATH add it

.bashrc
```sh
export PATH="$PATH:$HOME/.local/bin"
```
  - up to restart shell session, locad environment variables in the current shell session
```sh
source ~/.bashrc
```

- Terraform - IaC - to go for the GitOps way of homelab, reprocucible






