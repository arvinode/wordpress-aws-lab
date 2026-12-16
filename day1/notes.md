\# Day 1: WordPress on EC2



\- Created an IAM user (arvin-admin) with AdministratorAccess, and stopped using root.

\- Created an IAM role (ec2-wordpress-role) with AmazonSSMManagedInstanceCore, so I can connect with Session Manager. No SSH keys, no port 22.

\- Launched an Amazon Linux 2023 t3.micro. Security group allows only HTTP on port 80.

\- Installed Apache, PHP and MariaDB.

\- Created a database and a separate database user for WordPress (least privilege).

\- Downloaded WordPress into /var/www/html and finished the setup in the browser.

