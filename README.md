# maintenance-mode

Static maintenance page served by a hardened nginx container. Supports Romanian and English via a CSS-only language switcher.

## Use published image (`concosminx/maintenance-mode`)

### Linux

```bash
docker rm -f maintenance-mode 2>/dev/null
docker pull concosminx/maintenance-mode
docker run -d --name maintenance-mode -p 19090:8080 --read-only --tmpfs /tmp --tmpfs /var/cache/nginx --tmpfs /var/run --security-opt no-new-privileges:true --cap-drop ALL concosminx/maintenance-mode
```

### Windows (CMD)

```cmd
docker rm -f maintenance-mode 2>nul
docker pull concosminx/maintenance-mode
docker run -d --name maintenance-mode -p 19090:8080 --read-only --tmpfs /tmp --tmpfs /var/cache/nginx --tmpfs /var/run --security-opt no-new-privileges:true --cap-drop ALL concosminx/maintenance-mode
```

> Do **not** run from Git Bash on Windows — it converts `/tmp` to a Windows path and breaks `--tmpfs`.

## Build locally

### Linux

```bash
docker rm -f maintenance-mode 2>/dev/null
docker build -t maintenance-mode .
docker run -d --name maintenance-mode -p 19090:8080 --read-only --tmpfs /tmp --tmpfs /var/cache/nginx --tmpfs /var/run --security-opt no-new-privileges:true --cap-drop ALL maintenance-mode
```

### Windows (CMD)

```cmd
docker rm -f maintenance-mode 2>nul
docker build -t maintenance-mode .
docker run -d --name maintenance-mode -p 19090:8080 --read-only --tmpfs /tmp --tmpfs /var/cache/nginx --tmpfs /var/run --security-opt no-new-privileges:true --cap-drop ALL maintenance-mode
```

> Do **not** run from Git Bash on Windows — it converts `/tmp` to a Windows path and breaks `--tmpfs`.
