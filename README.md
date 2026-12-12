# My HomeLab 2027 

[DONE]

- server  
 - Fujitsu q920 16gb ram

 - PROXMOX update pve
   - 192.168.1.100

 - LINUX update srv11, srv12, srv13, srv21
   - srv11 192.168.1.111 (2gb ram)
   - srv12 192.168.1.111 (2gb ram)
   - srv13 192.168.1.111 (2gb ram)
   - srv21 192.168.1.111 (2gb ram)
     ``` apt -y update && apt -y upgrade && apt -y autoremove ```

 - VPN netbird connect every server ( up to define a different access strategy )
   ``` curl -fsSL https://pkgs.netbird.io/install.sh | sh ```
   ``` netbird up --management-url https://nb.simpledoers.work --allow-server-ssh --no-browser --log-level debug --setup-key $VPN_SETUP_KEY ```


- Thinkpad T14  64gb ram
- Thinkpad T480 32gb ram

- development virtual machine 
  - KVM - Virt Manager 
    - LINUX VM desk01, desk03 
      ``` apt -y update && apt -y upgrade && apt -y autoremove ```
      ``` netbird up --management-url https://nb.simpledoers.work --allow-server-ssh --no-browser --log-level debug --setup-key $VPN_SETUP_KEY ```

[TODO] 
- PROXMOX name pve 

- update k3s




