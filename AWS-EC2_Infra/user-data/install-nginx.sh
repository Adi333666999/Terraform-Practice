#!/bin/bash
set -e

yum update -y
yum install -y nginx

systemctl start nginx
systemctl enable nginx

cat <<EOF > /usr/share/nginx/html/index.html
<!DOCTYPE html>
<html>
<head>
  <title>Project 07 - Auto Scaling Web App</title>
</head>
<body>
  <h1>Deployed via Terraform & Auto Scaling Group</h1>
  <p>Hostname: $(hostname -f)</p>
</body>
</html>
EOF
