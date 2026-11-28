
# Start from the official Apache web server image
FROM httpd:2.4

# Copy our webpage into Apache's default website directory
COPY index.html /usr/local/apache2/htdocs/
