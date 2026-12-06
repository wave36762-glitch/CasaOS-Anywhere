<div align="center">
  <img src="icon.ico" alt="Project Icon" width="1024" height="1024" />
</div>

# casaos-docker-installer

Run [CasaOS](https://casaos.io) on ZimaOS like it's any Linux distribution that can run Docker. It's a small install script
around the [`dockurr/casa`](https://hub.docker.com/r/dockurr/casa) image.

Works on **amd64** and **arm64**. Unofficial: not affiliated with IceWhale or dockur.

## Quick start

Requirements: Linux, Curl, Docker, sudo.

```bash
curl -fsSL https://raw.githubusercontent.com/wave36762-glitch/CasaOS-Anywhere/refs/heads/ZimaOS/Install.sh | sudo bash
wget -qO- https://raw.githubusercontent.com/wave36762-glitch/CasaOS-Anywhere/refs/heads/ZimaOS/Install.sh | sudo bash
sudo bash Install.sh
```

Then open `http://<your-ip>:8080`.

## Versions

| Version | Host Docker socket | USB | Host CPU/sys stats | ZimaOS root filesystem (`/media:/mnt/root`) | Full app access (`/var/lib/casaos/apps:/var/lib/casaos/apps`)
|---|---|---|---|---|
| minimal | yes | no | no | no | yes
| standard | yes | yes | yes | no | yes
| full | yes | yes | yes | yes | yes

## How it works

CasaOS runs in a container and shares the **host's** Docker through
`/var/run/docker.sock`. Apps you install are normal containers on your host
(not nested), so `docker ps` shows everything and they keep their own restart
policies. Your data lives in `/DATA`.

## Security

The container runs with `--privileged` and has access to the Docker socket but has the same permitions as official casaos because the official casaos installation script runs with root (sudo bash). That is equivalent to root on the host, even in versions without the filesystem mount. Only use it on machines where you accept that.

## Uninstall

```bash
curl -fsSL https://raw.githubusercontent.com/wave36762-glitch/CasaOS-Anywhere/refs/heads/ZimaOS/Uninstall.sh | sudo bash
wget -qO- https://raw.githubusercontent.com/wave36762-glitch/CasaOS-Anywhere/refs/heads/ZimaOS/Uninstall.sh | sudo bash
bash Uninstall.sh
```

## Troubleshooting

- Port 8080 already in use: change the `-p` mapping in the script.
- `docker run` fails on `/dev/bus/usb`: use the minimal version.

## Credits

CasaOS by IceWhale, container image by dockur.

## Last Message

Install and have fun!
