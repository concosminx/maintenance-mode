# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

Static maintenance page served by a hardened nginx Docker container. Single HTML file with a CSS-only RO/EN language switcher and dark theme. No build tools, no dependencies beyond Docker.

## Deploy commands

**Linux — redeploy (stop + rebuild + run):**
```bash
docker rm -f maintenance-mode 2>/dev/null; docker build -t maintenance-mode . && docker run -d --name maintenance-mode -p 19090:8080 --read-only --tmpfs /tmp --tmpfs /var/cache/nginx --tmpfs /var/run --security-opt no-new-privileges:true --cap-drop ALL maintenance-mode
```

**Windows PowerShell — redeploy:**
```powershell
docker rm -f maintenance-mode 2>$null; docker build -t maintenance-mode .; docker run -d --name maintenance-mode -p 19090:8080 --read-only --tmpfs /tmp --tmpfs /var/cache/nginx --tmpfs /var/run --security-opt no-new-privileges:true --cap-drop ALL maintenance-mode
```

> Do NOT run from Git Bash on Windows — it converts `/tmp` to a Windows path and breaks `--tmpfs`.

**Stop:**
```bash
docker rm -f maintenance-mode
```

**Scan for CVEs:**
```bash
docker run --rm -v /var/run/docker.sock:/var/run/docker.sock aquasec/trivy image maintenance-mode
```

The app is available at http://localhost:19090.

## Architecture

The container is fully read-only at runtime. The three `--tmpfs` mounts (`/tmp`, `/var/cache/nginx`, `/var/run`) are required because nginx writes its PID file and cache buffers there. Removing any of them will crash nginx on startup.

The language switcher in `index.html` is CSS-only using hidden `<input type="radio">` elements and the `:checked ~ .page` general sibling combinator — no JavaScript. This is intentional: `Content-Security-Policy: default-src 'self'` blocks inline scripts.

The CSP header allows `style-src 'self' 'unsafe-inline'` because the CSS lives in a `<style>` tag. Tightening this to remove `'unsafe-inline'` would require moving styles to an external `.css` file served from the same origin.

## Key constraints

- Base image: `nginxinc/nginx-unprivileged:1.31.1-alpine3.23` (nginx uid 101, listens on 8080, not 80)
- `--cap-drop ALL` means no Linux capabilities — nginx on port 8080 needs none
- When upgrading the base image tag, verify the new tag at https://hub.docker.com/r/nginxinc/nginx-unprivileged/tags and update the digest in `Dockerfile`
