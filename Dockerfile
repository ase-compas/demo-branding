FROM lfenergy/compas-open-scd:v0.44.0.21

# Only the customer branding stylesheet is replaced.
COPY conf/customer-branding.css /usr/share/nginx/html/css/customer-branding.css
COPY conf/customer-branding.json /usr/share/nginx/html/conf/customer-branding.json
COPY conf/logo-IslandGrid.png /usr/share/nginx/html/img/logo-IslandGrid.png
