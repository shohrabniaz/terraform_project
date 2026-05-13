resource "aws_route53_record" "backend_domain_record" {
  zone_id = "Z05967163Q1CIUEEAALTF" 
  name    = "meridian-api-dev.meridian.dev"
  type    = "CNAME"
  ttl     = "60"
  records = [aws_elastic_beanstalk_environment.elasticenv.cname]
  depends_on = [aws_elastic_beanstalk_environment.elasticenv]
}