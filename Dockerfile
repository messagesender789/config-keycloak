# Keycloak Railway Dockerfile
FROM quay.io/keycloak/keycloak:26.5.5

# Copy custom providers (webhook JARs)
COPY keycloak/providers/*.jar /opt/keycloak/providers/
COPY keycloak-config/providers/*.jar /opt/keycloak/providers/

# Copy realm import configuration
COPY keycloak-config/e-menu-realm.json /opt/keycloak/data/import/

# Build the Keycloak image with providers
RUN /opt/keycloak/bin/kc.sh build

# Set entrypoint
ENTRYPOINT ["/opt/keycloak/bin/kc.sh"]
