# Use lightweight NGINX image
FROM nginx:alpine

# Remove default NGINX static files
RUN rm -rf /usr/share/nginx/html/*

# Copy your static content
COPY html/ /usr/share/nginx/html/

# Expose port (NGINX listens on 80)
EXPOSE 80

# Start NGINX in foreground
CMD ["nginx", "-g", "daemon off;"]