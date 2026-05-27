resource "aws_route53_record" "api" {
  zone_id    = var.route53_zone_id
  name       = local.api_fqdn
  type       = "CNAME"
  ttl        = 60
  records    = [aws_elastic_beanstalk_environment.api.cname]
  depends_on = [aws_elastic_beanstalk_environment.api]
}
