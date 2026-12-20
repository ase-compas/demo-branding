# @compas-bearingpoint-plugins/demo-theme@1.0.1
# Same tarball as `npm pack`. Copy the whole package, including README and package.json.
FROM alpine:3.22 AS external-plugins
ADD --checksum=sha256:2545818d6b06b5b3b2ccace51727abb7ca8cad0cc78340ea5e1988bdb840cc7b \
    https://registry.npmjs.org/@compas-bearingpoint-plugins/demo-theme/-/demo-theme-1.0.1.tgz \
    /tmp/demo-theme.tgz
RUN mkdir -p /opt/demo-theme \
 && tar -xzf /tmp/demo-theme.tgz -C /opt/demo-theme --strip-components=1

FROM lfenergy/compas-open-scd:v0.44.0.29

# Customer brand, plug-in list, the Hello World demo plug-in, and Demo Theme.
COPY conf/customer-branding.css /usr/share/nginx/html/css/customer-branding.css
COPY conf/customer-branding.json /usr/share/nginx/html/conf/customer-branding.json
COPY conf/customer-plugins.json /usr/share/nginx/html/conf/customer-plugins.json
COPY conf/logo-IslandGrid.png /usr/share/nginx/html/img/logo-IslandGrid.png
COPY external-plugins/demo-plugin/hello-world-plugin.js /usr/share/nginx/html/external-plugins/demo-plugin/hello-world-plugin.js
COPY --from=external-plugins /opt/demo-theme/ /usr/share/nginx/html/external-plugins/demo-theme/

# content-security-policy domains:
# Same hosts as the base image. Change a domain by editing this file, then rebuild.
COPY nginx/csp-script-origins.txt /etc/nginx/csp-script-origins.txt
