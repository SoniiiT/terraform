resource "technitium_record_ptr" "ptr" {
  for_each = var.ptr_records

  zone     = technitium_zone.reverse.zone
  domain   = trimsuffix("${each.value.name}.${var.reverse_dns_zone}", ".")
  ptr_name = trimsuffix(each.value.ptr, ".")
  ttl      = coalesce(each.value.ttl, var.dns_ttl)
}