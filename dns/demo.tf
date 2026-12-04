resource "technitium_record_a" "demo" {
  for_each = var.demo_records

  zone       = technitium_zone.demo.zone
  domain     = trimsuffix("${each.value.name}.${var.demo_dns_zone}", ".")
  ip_address = each.value.addresses[0]
  ttl        = coalesce(each.value.ttl, var.dns_ttl)
}