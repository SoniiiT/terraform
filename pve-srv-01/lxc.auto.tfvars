#VMID: 100 - 199
lxc_containers = {
  # lxc-technitium: DNS-Server (Technitium). lxc-bind9 wurde ersetzt und
    # ist entfernt. Cores 2 (Host-Last, DNS-Antwortzeit).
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

  # Paperless-ngx: Dokumentenarchiv (Gehaltsabrechnungen, Personio-Dokumente, OCR).
  # Ubuntu 24.04 Docker-Guest (Repo-Default). 2 Cores, 4GB RAM fuer OCR.
  "lxc-paperless" = {
    vmid         = 210
    cores        = 2
    memory       = 4096
    ip           = "192.168.178.54"
    os_disk_size = "50G"
  }

  "lxc-home-services" = {
    vmid         = 208
    cores        = 2
    memory       = 2048
    ip           = "192.168.178.55"
    os_disk_size = "20G"
  }
}
