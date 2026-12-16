#!/bin/bash
sudo dnf update -y
sudo dnf install -y httpd php php-mysqlnd mariadb105-server
sudo systemctl enable --now httpd mariadb
cd /tmp
wget https://wordpress.org/latest.tar.gz
tar -xzf latest.tar.gz
sudo cp -r wordpress/* /var/www/html/
sudo chown -R apache:apache /var/www/html