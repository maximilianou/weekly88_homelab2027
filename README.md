# My HomeLab 2027 

[TODO] 

- server  
 - Fujitsu q920 16gb ram
 - PROXMOX update pve
 - LINUX update srv01, srv11, srv12, srv13, srv21
   ``` apt -y update && apt -y upgrade && apt -y autoremove ```
 - VPN netbird connect every server ( up to define a different access strategy )
   ``` curl -fsSL https://pkgs.netbird.io/install.sh | sh ```
   ``` netbird up --management-url https://nb.simpledoers.work --allow-server-ssh --no-browser --log-level debug --setup-key $VPN_SETUP_KEY ```
- development virtual machine 
  - KVM - Virt Manager 
    - LINUX VM desk01, desk03 
      ``` apt -y update && apt -y upgrade && apt -y autoremove ```
      ``` netbird up --management-url https://nb.simpledoers.work --allow-server-ssh --no-browser --log-level debug --setup-key $VPN_SETUP_KEY ```

- PROXMOX name pve 

- update k3s




