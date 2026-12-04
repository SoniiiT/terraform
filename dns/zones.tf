# Authoritative zones on Technitium
# Internal forward zone
resource "technitium_zone" "home" {
  zone = trimsuffix(var.dns_zone, ".")
}

# Reverse zone (192.168.178.0/24)
resource "technitium_zone" "reverse" {
  zone = trimsuffix(var.reverse_dns_zone, ".")
}

# Dev / Demo zones (currently empty, kept for consistency)
resource "technitium_zone" "dev" {
  zone = trimsuffix(var.dev_dns_zone, ".")
}

resource "technitium_zone" "demo" {
  zone = trimsuffix(var.demo_dns_zone, ".")
}