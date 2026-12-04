#VMID: 100 - 199
lxc_containers = {
  "lxc-bind9" = {
    vmid   = 100
    cores  = 1
    memory = 1024
    ip     = "192.168.178.3"
  }
  # lxc-technitium ersetzt lxc-bind9 (BIND -> Technitium DNS)
  # Temporäre IP .41 für die Anlage; Cutover auf 192.168.178.3 erfolgt
  # erst NACH Stopp von lxc-bind9 (kein IP-Konflikt im Netz).
  "lxc-technitium" = {
    vmid         = 109
    cores        = 1
    memory       = 4096
    ip           = "192.168.178.41"
    os_disk_size = "32G"
  }
  "lxc-remotely" = {
    vmid   = 103
    cores  = 1
    memory = 8192
    ip     = "192.168.178.46"
  }
  "lxc-homelable" = {
    vmid         = 207
    cores        = 2
    memory       = 2048
    ip           = "192.168.178.52"
    os_disk_size = "20G"
  }
}