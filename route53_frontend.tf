resource "aws_route53_record" "frontend_domain_record" {
  zone_id = var.route53_zone_id
  name    = "${var.environment}.${var.domain_name}"
  type    = "CNAME"
  ttl     = "60"
  records = [aws_elastic_beanstalk_environment.frontend_elasticenv.cname]
  depends_on = [aws_elastic_beanstalk_environment.frontend_elasticenv]
}