FROM php:8.2-cli

# Set working directory
WORKDIR /var/www/html

# Copy project files
COPY . .

# Create storage files and grant write permissions so PHP can modify them
RUN touch users.json error.log && \
    chmod 666 users.json error.log

# Render dynamically sets the PORT environment variable (default 10000)
ENV PORT=10000

# Start PHP built-in web server in the background (for Render Health Checks)
# AND start the bot polling script in the foreground
CMD php -S 0.0.0.0:$PORT -t /var/www/html & php index.php