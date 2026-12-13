# My HomeLab 2027 

[DONE]

- server  
 - Fujitsu q920 16gb ram

 - PROXMOX update pve (proxmox 9.3.1)
   - 192.168.1.100

 - LINUX update srv11, srv12, srv13, srv21 ( debian 13 trixie )
   - srv11 192.168.1.111 (2gb ram)
   - srv12 192.168.1.111 (2gb ram)
   - srv13 192.168.1.111 (2gb ram)
   - srv21 192.168.1.111 (2gb ram)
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

- kubernetes
  - k3s
```
curl -fsSL https://get.k3s.io | sh -
```

```
root@srv21:~# curl -fsSL https://get.k3s.io | K3S_KUBECONFIG_MODE="644"  sh -
```

[TODO] 
- PROXMOX name pve 

- update k3s




