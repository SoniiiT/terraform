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
  # Pelican Game Panel - Test-/Produktionsinstanz (AMP-Alternative).
  # Specs angelehnt an lxc-amp (6 Cores, 32GB). Rootfs 32G auf M2-Storage,
  # Game-Server-Daten 480G auf HDD-Storage (mountpoint /var/lib/pelican).
  # Debian 12 minimal (leichtgewichtiger als Ubuntu-24.04-Bloat fuer Docker-Guest).
  "lxc-pelican" = {
    vmid                 = 205
    cores                = 6
    memory               = 65536
    ip                   = "192.168.178.40"
    os_disk_size         = "32G"
    data_disk_size       = "480G"
    data_disk_mountpoint = "/var/lib/pelican"
    ostemplate           = "local:vztmpl/debian-12-standard_12.12-1_amd64.tar.zst"
    ostype               = "debian"
  }
  # Ansilume - WEGWERF-DEMO (Ansible-UI-Alternative, Docker). Nur zum Durchklicken,
  # kein onboot. Loeschen nach Entscheidung.
  "lxc-ansilume" = {
    vmid         = 110
    cores        = 2
    memory       = 4096
    ip           = "192.168.178.55"
    os_disk_size = "20G"
    onboot       = false
  }
  # SculptOps - WEGWERF-DEMO (Ansible-UI-Alternative, Docker). Nur zum Durchklicken,
  # kein onboot. Loeschen nach Entscheidung.
  "lxc-sculptops" = {
    vmid         = 111
    cores        = 2
    memory       = 4096
    ip           = "192.168.178.56"
    os_disk_size = "20G"
    onboot       = false
  }
}