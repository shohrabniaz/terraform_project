resource "aws_route53_record" "frontend_domain_record" {
  zone_id = "Z05967163Q1CIUEEAALTF"  
  name    = "meridian-dev.meridian.dev"
  type    = "CNAME"
  ttl     = "60"
  records = [aws_elastic_beanstalk_environment.frontend_elasticenv.cname]
  depends_on = [aws_elastic_beanstalk_environment.frontend_elasticenv]
}