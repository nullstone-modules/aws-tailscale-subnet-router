locals {
  advertise_tags = join(",", [for t in var.tags : "tag:${t}"])

  cloud_init = <<EOF
#!/bin/bash

yum install -y yum-utils
yum-config-manager --add-repo https://pkgs.tailscale.com/stable/amazon-linux/2/tailscale.repo
yum install -y tailscale
systemctl enable --now tailscaled

echo 'net.ipv4.ip_forward = 1' | sudo tee -a /etc/sysctl.d/99-tailscale.conf
echo 'net.ipv6.conf.all.forwarding = 1' | sudo tee -a /etc/sysctl.d/99-tailscale.conf
sysctl -p /etc/sysctl.d/99-tailscale.conf

tailscale up \
  --advertise-routes=${local.vpc_cidr} \
  --advertise-tags=${local.advertise_tags} \
  --auth-key=${var.auth_key}

EOF
}
