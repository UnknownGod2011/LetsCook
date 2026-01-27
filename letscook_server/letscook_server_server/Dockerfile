# Use a specific Dart version
FROM dart:3.10.7

# Set the working directory in the container
WORKDIR /app

# Copy pubspec files first for better caching
COPY pubspec.yaml pubspec.lock ./

# Get dependencies
RUN dart pub get

# Copy the rest of the application
COPY . .

# Expose the ports the app runs on
EXPOSE 8080 8081 8082

# Run the server directly with dart
CMD ["dart", "bin/main.dart"]