output "region" {
  value       = local.region
  description = "string ||| The AWS region where the subnet router resides."
}

output "adminer" {
  value = {
    role_arn = aws_iam_role.adminer.arn
  }
  description = "object({ role_arn: string }) ||| The IAM role ARN for Adminer that can access the EC2 instance."
}

output "private_urls" {
  value       = local.private_urls
  description = "list(string) ||| A list of URLs only accessible inside the network"
}

output "public_urls" {
  value       = local.public_urls
  description = "list(string) ||| A list of URLs accessible to the public"
}
