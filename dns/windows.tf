resource "technitium_record_a" "windows" {
  for_each = var.windows_records

  zone       = technitium_zone.home.zone
  domain     = trimsuffix("${each.value.name}.${var.dns_zone}", ".")
  ip_address = each.value.addresses[0]
  ttl        = coalesce(each.value.ttl, var.dns_ttl)
}