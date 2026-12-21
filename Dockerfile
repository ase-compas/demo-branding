# @compas-bearingpoint-plugins/demo-theme@1.0.1 from package-lock.json.
# The image gets the whole package: index.js, package.json, README, and img.
FROM node:24-alpine AS external-plugins
WORKDIR /opt
COPY package.json package-lock.json ./
RUN npm ci --omit=dev --ignore-scripts

FROM lfenergy/compas-open-scd:v0.44.0.29

# Customer brand, plug-in list, the Hello World demo plug-in, and Demo Theme.
COPY conf/customer-branding.css /usr/share/nginx/html/css/customer-branding.css
COPY conf/customer-branding.json /usr/share/nginx/html/conf/customer-branding.json
COPY conf/customer-plugins.json /usr/share/nginx/html/conf/customer-plugins.json
COPY conf/logo-IslandGrid.png /usr/share/nginx/html/img/logo-IslandGrid.png
COPY external-plugins/demo-plugin/hello-world-plugin.js /usr/share/nginx/html/external-plugins/demo-plugin/hello-world-plugin.js
COPY --from=external-plugins \
    /opt/node_modules/@compas-bearingpoint-plugins/demo-theme/ \
    /usr/share/nginx/html/external-plugins/demo-theme/

# content-security-policy domains:
# Same hosts as the base image. Change a domain by editing this file, then rebuild.
COPY nginx/csp-script-origins.txt /etc/nginx/csp-script-origins.txt
