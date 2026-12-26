# Rebuild sw.js after the customer files are in the site tree.
# Workbox hashes whatever is in that tree, so the precache matches this image.
FROM lfenergy/compas-open-scd:v0.44.0.29 AS base

FROM node:20-bookworm-slim AS precache
WORKDIR /work
RUN npm install --no-save --no-package-lock workbox-cli@6.6.1
COPY workbox-config.cjs /work/workbox-config.cjs
COPY --from=base /usr/share/nginx/html /work/dist
COPY conf/customer-branding.css /work/dist/css/customer-branding.css
COPY conf/customer-branding.json /work/dist/conf/customer-branding.json
COPY conf/customer-plugins.json /work/dist/conf/customer-plugins.json
COPY conf/logo-IslandGrid.png /work/dist/img/logo-IslandGrid.png
COPY external-plugins/demo-plugin/hello-world-plugin.js /work/dist/external-plugins/demo-plugin/hello-world-plugin.js
RUN ./node_modules/.bin/workbox generateSW workbox-config.cjs \
 && rm -f /work/dist/sw.js.map

FROM base
USER root
COPY --from=precache /work/dist/. /usr/share/nginx/html
# COPY keeps files that the precache stage removed. The base image ships a map
# for its own sw.js.
RUN rm -f /usr/share/nginx/html/sw.js.map
USER 101
# content-security-policy domains:
# Same hosts as the base image. Change a domain by editing this file, then rebuild.
COPY nginx/csp-script-origins.txt /etc/nginx/csp-script-origins.txt
