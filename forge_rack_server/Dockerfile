# Build stage
FROM dart:3.8.0 AS build

WORKDIR /app

# This repo uses a Dart workspace at the monorepo root. The server image only
# needs the server and client packages (no Flutter SDK in the Dart image).
COPY pubspec.lock ./
COPY forge_rack_client/ forge_rack_client/
COPY forge_rack_server/ forge_rack_server/
RUN printf 'name: _\npublish_to: none\nenvironment:\n  sdk: "^3.8.0"\nworkspace:\n  - forge_rack_client\n  - forge_rack_server\n' > pubspec.yaml

WORKDIR /app/forge_rack_server
RUN dart pub get
RUN dart compile exe bin/main.dart -o bin/server

# Final stage
FROM alpine:latest

# Environment variables
ENV runmode=production
ENV serverid=default
ENV logging=normal
ENV role=monolith

# Copy runtime dependencies
COPY --from=build /runtime/ /

# Copy compiled server executable
COPY --from=build /app/forge_rack_server/bin/server server

# Copy configuration files and resources
COPY --from=build /app/forge_rack_server/config/ config/
COPY --from=build /app/forge_rack_server/config/docker.yaml config/development.yaml
COPY --from=build /app/forge_rack_server/web/ web/
COPY --from=build /app/forge_rack_server/migrations/ migrations/

# This file is required to enable the endpoint log filter in Insights.
COPY --from=build /app/forge_rack_server/lib/src/generated/protocol.yaml lib/src/generated/protocol.yaml

# Expose ports
EXPOSE 8080
EXPOSE 8081
EXPOSE 8082

# Define the entrypoint command
ENTRYPOINT ./server --mode=$runmode --server-id=$serverid --logging=$logging --role=$role
