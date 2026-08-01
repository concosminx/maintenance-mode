# maintenance-mode

> Static maintenance page served by a hardened nginx container.  
> Supports Romanian and English via a CSS-only language switcher, no JavaScript required.

---

## Quick start — published image

Pull and run the pre-built image from Docker Hub (`concosminx/maintenance-mode`).

**Linux**

```sh
docker rm -f maintenance-mode 2>/dev/null
docker pull concosminx/maintenance-mode
docker run -d \
  --name maintenance-mode \
  -p 19090:8080 \
  --read-only \
  --tmpfs /tmp \
  --tmpfs /var/cache/nginx \
  --tmpfs /var/run \
  --security-opt no-new-privileges:true \
  --cap-drop ALL \
  # --network your-network \
  concosminx/maintenance-mode
```

**Windows (CMD)**

```cmd
docker rm -f maintenance-mode 2>nul
docker pull concosminx/maintenance-mode
docker run -d ^
  --name maintenance-mode ^
  -p 19090:8080 ^
  --read-only ^
  --tmpfs /tmp ^
  --tmpfs /var/cache/nginx ^
  --tmpfs /var/run ^
  --security-opt no-new-privileges:true ^
  --cap-drop ALL ^
  --network your-network ^
  concosminx/maintenance-mode
```

> [!WARNING]
> Do **not** run from Git Bash on Windows — it converts `/tmp` to a Windows path and breaks `--tmpfs`. Use CMD or PowerShell.

---

## Build locally

**Linux**

```sh
docker build -t maintenance-mode .
docker run -d \
  --name maintenance-mode \
  -p 19090:8080 \
  --read-only \
  --tmpfs /tmp \
  --tmpfs /var/cache/nginx \
  --tmpfs /var/run \
  --security-opt no-new-privileges:true \
  --cap-drop ALL \
  # --network your-network \
  maintenance-mode
```

**Windows (CMD)**

```cmd
docker build -t maintenance-mode .
docker run -d ^
  --name maintenance-mode ^
  -p 19090:8080 ^
  --read-only ^
  --tmpfs /tmp ^
  --tmpfs /var/cache/nginx ^
  --tmpfs /var/run ^
  --security-opt no-new-privileges:true ^
  --cap-drop ALL ^
  --network your-network ^
  maintenance-mode
```

---

## Stop

```sh
docker rm -f maintenance-mode
```

---

## Access

<<<<<<< HEAD
http://localhost:19090

## Security

| Measure | Details |
|---|---|
| Pinned base image | `nginxinc/nginx-unprivileged:1.31.1-alpine3.23` |
| Non-root user | uid 101 |
| Read-only filesystem | `--read-only` + tmpfs for nginx write paths |
| No Linux capabilities | `--cap-drop ALL` |
| No privilege escalation | `--security-opt no-new-privileges:true` |
| Security headers | X-Frame-Options, X-Content-Type-Options, CSP, Referrer-Policy |

## Versioning

To create and push a new tag:

1. Decide on the tag name (e.g., `v1.0.0`).
2. Run `git tag v1.0.0` to create the tag locally.
3. Run `git push origin v1.0.0` to push it to the remote repository.

> Note: Ensure you're on the `main` branch before tagging to avoid unintended commits.
=======
Open http://localhost:19090 in your browser.
>>>>>>> 8792969b9aef09dadfdf422d495e3595fcbce8aa
