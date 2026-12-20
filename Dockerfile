FROM lfenergy/compas-open-scd:v0.44.0.29

# Customer brand, plug-in list, and the Hello World demo plug-in.
COPY conf/customer-branding.css /usr/share/nginx/html/css/customer-branding.css
COPY conf/customer-branding.json /usr/share/nginx/html/conf/customer-branding.json
COPY conf/customer-plugins.json /usr/share/nginx/html/conf/customer-plugins.json
COPY conf/logo-IslandGrid.png /usr/share/nginx/html/img/logo-IslandGrid.png
COPY external-plugins/demo-plugin/hello-world-plugin.js /usr/share/nginx/html/external-plugins/demo-plugin/hello-world-plugin.js

# content-security-policy domains:
# Same hosts as the base image. Change a domain by editing this file, then rebuild.
COPY nginx/csp-script-origins.txt /etc/nginx/csp-script-origins.txt
