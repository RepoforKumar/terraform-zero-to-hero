#!/bin/bash
set -euxo pipefail
dnf update -y
dnf install -y httpd
TOKEN=$(curl -X PUT "http://169.254.169.254/latest/api/token" -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")
INSTANCE_ID=$(curl -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/instance-id)
cat > /var/www/html/index.html <<EOF
<!doctype html>
<html><head><title>Terraform ALB Demo</title></head>
<body><h1>Terraform VPC and ALB Demo</h1><p>Served by EC2 instance: $INSTANCE_ID</p></body></html>
EOF
systemctl enable --now httpd
