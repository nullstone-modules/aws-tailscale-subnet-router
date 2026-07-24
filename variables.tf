variable "admin_ssh_public_key" {
  type    = string
  default = ""

  description = <<EOF
The admin SSH public key to add to the subnet router's authorized_keys file.
This allows an admin to access the subnet router over SSH.
This parameter is only used at launch time, changing it will have no effect.

This is optional. The instance is registered with AWS Systems Manager,
so an admin can always open a shell using `aws ssm start-session`.
If left empty, no EC2 key pair is created and there is no SSH access.
EOF
}

variable "instance_type" {
  type        = string
  default     = "t3.nano"
  description = <<EOF
Instance Type that dictates CPU, Memory, network bandwidth, and file storage type and bandwidth.
See https://aws.amazon.com/ec2/instance-types/ for EC2 instance types.
EOF
}

variable "auth_key" {
  type        = string
  sensitive   = true
  description = <<EOF
Use an auth key to automatically register the subnet router with Tailscale.
Visit [Keys](https://login.tailscale.com/admin/settings/keys) to create an auth key.
For security reasons, set the auth key to expire in 1 day and *not* be reusable.
If this subnet router is recreated, a new auth key is necessary to register with Tailscale.
EOF
}

variable "tags" {
  type    = list(string)
  default = []

  description = <<EOF
A list of tags that will be used to register this node with tailscale.
This module will add `tag:` prefix so don't add it.

Before adding a tag here, the tag must be added in the tailscale admin.

See https://tailscale.com/kb/1068/tags for more information on tailscale tags.
EOF
}
