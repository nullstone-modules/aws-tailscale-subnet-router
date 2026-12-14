# 0.3.0 (Dec 14, 2026)
* Allowed `sts:SetSourceIdentity` in the `adminer` role trust policy; Nullstone sets a source identity when assuming the role.
* Added `session_duration` (3600) to the `adminer` output. The output is now `{ role_arn, session_duration }`.
* Fixed the SSM document ARNs in the `adminer` policy to use the instance's region instead of `us-east-1`.

# 0.2.2 (Sep 21, 2026)
* Tagged the instance root EBS volume with the workspace tags. Provider `default_tags` only reach the volume at instance creation.

# 0.2.1 (Jul 24, 2026)
* Made `admin_ssh_public_key` optional. When empty, no EC2 key pair is created; admins can use AWS Systems Manager (`aws ssm start-session`) for shell access.

# 0.2.0 (Jun 19, 2026)
* Upgraded `nullstone-io/ns` provider to `~> 0.11.0`.
* Used `aws_tags` from `data.ns_workspace` to tag all resources via provider `default_tags`.

# 0.1.1 (Mar 05, 2026)
* Upgrade to latest ns terraform provider to improve env var interpolation

# 0.1.0 (Unreleased)
* Initial release.
