# Email authentication for goldentooth.net (Fastmail). SPF soft-fails anything
# but Fastmail; DMARC starts at p=none with aggregate reports to the shared
# address on tenesm.us (authorized there by goldentooth.net._report._dmarc.tenesm.us).
# Tighten dmarc_policy to quarantine, then reject, once the reports are clean.

variable "dmarc_policy" {
  description = "DMARC TXT value for goldentooth.net."
  type        = string
  default     = "v=DMARC1; p=none; rua=mailto:dmarc-reports@tenesm.us; adkim=r; aspf=r; fo=1"
}

import {
  to = aws_route53_record.spf
  id = "${local.zone_id}_goldentooth.net_TXT"
}

resource "aws_route53_record" "spf" {
  zone_id = local.zone_id
  name    = "goldentooth.net"
  type    = "TXT"
  ttl     = 300
  records = ["v=spf1 include:spf.messagingengine.com ~all"]
}

resource "aws_route53_record" "dmarc" {
  zone_id = local.zone_id
  name    = "_dmarc.goldentooth.net"
  type    = "TXT"
  ttl     = 300
  records = [var.dmarc_policy]
}
