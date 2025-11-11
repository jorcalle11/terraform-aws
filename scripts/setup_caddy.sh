#!/bin/bash

set -e

# Update system packages
sudo apt-get update -y

# Install Caddy
sudo apt install -y debian-keyring debian-archive-keyring apt-transport-https curl
curl -1sLf 'https://dl.cloudsmith.io/public/caddy/stable/gpg.key' | sudo gpg --dearmor -o /usr/share/keyrings/caddy-stable-archive-keyring.gpg
curl -1sLf 'https://dl.cloudsmith.io/public/caddy/stable/debian.deb.txt' | sudo tee /etc/apt/sources.list.d/caddy-stable.list
chmod o+r /usr/share/keyrings/caddy-stable-archive-keyring.gpg
chmod o+r /etc/apt/sources.list.d/caddy-stable.list
sudo apt update
sudo apt install caddy

# Get instance metadata
AZ=$(curl -s http://169.254.169.254/latest/meta-data/placement/availability-zone)
IP=$(curl -s http://169.254.169.254/latest/meta-data/public-ipv4)
ID=$(curl -s http://169.254.169.254/latest/meta-data/instance-id)


# Create web root and HTML file
mkdir -p /var/www/html
echo "<html><body><h1>Caddy Server</h1><p>Server running in $AZ with IP $IP and Instance ID $ID</p></body></html>" | tee /var/www/html/index.html

# Configure Caddy
CADDYFILE_PATH="/etc/caddy/Caddyfile"
bash -c "cat > $CADDYFILE_PATH" <<EOL
:80 {
    root * /var/www/html
    file_server
}
EOL

sudo systemctl restart caddy
echo "Caddy installation and setup completed."

