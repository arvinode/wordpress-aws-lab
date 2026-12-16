\# Day 1: WordPress on EC2



\- Created an IAM user (arvin-admin) with AdministratorAccess, and stopped using root.

\- Created an IAM role (ec2-wordpress-role) with AmazonSSMManagedInstanceCore, so I can connect with Session Manager. No SSH keys, no port 22.

\- Launched an Amazon Linux 2023 t3.micro. Security group allows only HTTP on port 80.

\- Installed Apache, PHP and MariaDB.

\- Created a database and a separate database user for WordPress (least privilege).

\- Downloaded WordPress into /var/www/html and finished the setup in the browser.



\## Docker version

\- Stopped Apache and MariaDB on the host, so port 80 was free.

\- Installed Docker and the Docker Compose plugin on EC2.

\- Added ec2-user to the docker group, so I can run Docker without sudo.

\- Wrote docker-compose.yml with two services: db (MariaDB) and wordpress.

\- The WordPress container reaches the database by the service name "db".

\- Port mapping 80:80 means host port 80 goes to container port 80.

\- Named volumes keep the database and uploads when containers are removed.

\- Passwords come from a .env file, which is in .gitignore and never pushed.

\- Image is a read-only template. Container is a running copy of it.

