# demo-branding

Smallest possible CoMPAS OpenSCD distribution with a custom customer brand.

The image is [`lfenergy/compas-open-scd:v0.44.0.29`](https://hub.docker.com/r/lfenergy/compas-open-scd/tags) plus the customer brand, the Hello World plug-in, and a rebuilt `sw.js`. The base image already links `customer-branding.css`.

Surfaces are a light green. Primary is dark green: the app bar, inactive editor tabs, and focused fields. Secondary is pink: the landing actions and the active editor tab. In dark mode the app bar stays dark green, the page turns deep green, and secondary shifts to a lighter pink so labels stay readable.

## Build

From this directory:

```sh
docker build -t demo-branding .
```

The build copies the base site, lays the customer files on top, and runs Workbox 6.6.1. `workbox-config.cjs` precaches `assets/**`, `external-plugins/**/*.{js,css,json}`, `conf/**`, `css/**`, `google/**`, `img/**`, `polyfill/**`, `init-js/**`, plus the root HTML, manifest, and icons. A file larger than 10 MB is left out. Opening `/` offline serves `index.html`.

## Run

```sh
docker run --rm -p 8080:8080 --name demo-branding demo-branding
```

Open [http://localhost:8080](http://localhost:8080).

## Allowed script hosts

`nginx/csp-script-origins.txt` replaces `/etc/nginx/csp-script-origins.txt` from the base image. The list is unchanged. One `https://host` per line, no path. Add or remove a line to allow another domain for scripts, styles, images, media, and plugin JSON, then rebuild.

Stop the container with Ctrl+C. A detached container (`docker run -d`) stops with `docker stop demo-branding`.

Set the theme under **Settings → Theme**: System default, Light, or Dark. The landing screenshots below are Light and Dark. The IED screenshot is Light.

Without a CoMPAS backend, startup shows the snackbar "Error communicating with CoMPAS Ecosystem". Close it to reach the landing page.

## Expected results

### Light theme

Pale green page, dark green app bar, pink action tiles.

![Light theme landing page](screenshots/light.png)

The third label, "Project from CIM", is cut off by the stock action button in the base image.

### Dark theme

Deep green page, dark green app bar, lighter pink action tiles.

![Dark theme landing page](screenshots/dark.png)

### IED editor

Open a project and select **IED**. In this shot `project.scd` is open and **Create Virtual IED** is showing.

![IED editor with the Create Virtual IED dialog](screenshots/IED-Plugin.png)
