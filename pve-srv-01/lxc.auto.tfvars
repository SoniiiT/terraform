#VMID: 100 - 199
lxc_containers = {
  "lxc-bind9" = {
    vmid   = 100
    cores  = 1
    memory = 1024
    ip     = "192.168.178.3"
    onboot = false
  }
  # lxc-technitium ersetzt lxc-bind9 (BIND -> Technitium DNS).
  # Cutover abgeschlossen 2026-12-04: lxc-bind9 gestoppt, Technitium
  # hat 192.168.178.3 übernommen. Cores 2 (Host-Last, DNS-Antwortzeit).
  "lxc-technitium" = {
    vmid         = 109
    cores        = 2
    memory       = 4096
    ip           = "192.168.178.3"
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