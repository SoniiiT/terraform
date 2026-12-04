resource "technitium_record_a" "dev" {
  for_each = var.dev_records

  zone       = technitium_zone.dev.zone
  domain     = trimsuffix("${each.value.name}.${var.dev_dns_zone}", ".")
  ip_address = each.value.addresses[0]
  ttl        = coalesce(each.value.ttl, var.dns_ttl)
}