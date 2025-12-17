locals {
  tags = merge(
    var.mandatory_tags,
    var.extra_tags
  )
}

