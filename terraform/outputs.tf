output "alb_dns" {
  value = aws_lb.main.dns_name
}

output "ecr_url" {
  value = aws_ecr_repository.app.repository_url
}

output "account" {
  value = data.aws_caller_identity.me.account_id
}

output "pipeline_name" {
  value = aws_codepipeline.p.name
}

output "github_connection_arn" {
  value = aws_codestarconnections_connection.gh.arn
}
