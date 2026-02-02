#!/bin/bash
# This script installs Nginx 
sudo apt-get update                                    # Update package lists
sudo apt-get install nginx -y                          # Install Nginx
sudo systemctl start nginx                             # Start Nginx service
sudo systemctl enable nginx                            ## Enable Nginx to start on boot


echo "<h1> teerform in one shot </h1>" | sudo tee /var/www/html/index.html  # Create a simple HTML file to test Nginx