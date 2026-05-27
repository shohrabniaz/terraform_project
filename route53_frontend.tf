resource "aws_route53_record" "frontend" {
  zone_id    = var.route53_zone_id
  name       = local.frontend_fqdn
  type       = "CNAME"
  ttl        = 60
  records    = [aws_elastic_beanstalk_environment.frontend.cname]
  depends_on = [aws_elastic_beanstalk_environment.frontend]
}
