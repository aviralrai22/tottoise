# Use Ubuntu as base
FROM ubuntu:22.04

# Install system dependencies
RUN apt-get update && \
    apt-get install -y curl git unzip xz-utils zip libglu1-mesa

# Install Flutter
RUN git clone https://github.com/flutter/flutter.git /usr/local/flutter
ENV PATH="/usr/local/flutter/bin:/usr/local/flutter/bin/cache/dart-sdk/bin:${PATH}"

# Enable Flutter web
RUN flutter channel stable && \
    flutter upgrade && \
    flutter config --enable-web

# Copy project files
WORKDIR /app
COPY . /app

# Get dependencies
RUN flutter pub get

# Build web
RUN flutter build web

# Install Node.js (to serve app)
RUN curl -fsSL https://deb.nodesource.com/setup_18.x | bash - && \
    apt-get install -y nodejs

# Install npm dependencies for Express server
RUN npm install express

# Expose port
EXPOSE 8080

# Start Express server (see server.js in previous messages)
CMD ["node", "server.js"]