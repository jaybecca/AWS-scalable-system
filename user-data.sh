#!/bin/bash
yum update -y
yum install -y httpd
systemctl start httpd
systemctl enable httpd

echo "Hello from scalable EC2 instance" > /var/www/html/index.html