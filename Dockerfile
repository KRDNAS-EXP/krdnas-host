# Minimal static HTTP server using node http-server
FROM node:24-alpine

WORKDIR /app

# Install a small static file server
RUN npm install -g http-server@14

# Default host used by your project (can be overridden at build/run time)
ARG DEFAULT_HOST=host.ph
ENV DEFAULT_HOST=${DEFAULT_HOST}

# Copy repository files into the image
COPY . .

EXPOSE 8080

# Serve files (no caching). The DEFAULT_HOST arg is available to tools/scripts if needed.
CMD ["http-server", "-p", "8080", "-c-1", "public"]
