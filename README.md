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

Open http://localhost:19090 in your browser.
