
# Use official lightweight Nginx image
FROM nginx:alpine

# Copy website files into Nginx web directory
COPY app/ /usr/share/nginx/html/

# Expose web server port
EXPOSE 80

# Start Nginx in foreground
CMD ["nginx", "-g", "daemon off;"]

