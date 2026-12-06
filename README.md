<div align="center">
  <img src="icon.ico" alt="Project Icon" width="1024" height="1024" />
</div>

# casaos-docker-installer

Run [CasaOS](https://casaos.io) on MacOS like any Linux distribution that can run Docker, It's a small install script
around [Brew](https://brew.sh) and [Colima Docker](https://colima.run)

Works on **amd64** and **arm64**. Unofficial: not affiliated with IceWhale or me.

## Quick start

Requirements: MacOS, Colima Docker (the script installs it if missing), Brew (the script installs it if missing), sudo.

```bash
curl -fsSL https://raw.githubusercontent.com/wave36762-glitch/CasaOS-Anywhere/refs/heads/MacOS/Install.sh | sudo bash
wget -qO- https://raw.githubusercontent.com/wave36762-glitch/CasaOS-Anywhere/refs/heads/MacOS/Install.sh | sudo bash
sudo bash Install.sh
```

Then open `http://<your-ip> or http://localhost`. Use localhost only when you are on the same machine.


## How it works

CasaOS runs in a VM (Colima Docker) and has access to the VM's whole disk. Your data lives in /DATA in the VM as the default path that CasaOS stores data in.

## Security

The script runs in sudo but most components like Colima Docker or Brew are totally safe to use.

## Uninstall

```bash
curl -fsSL https://raw.githubusercontent.com/wave36762-glitch/CasaOS-Anywhere/refs/heads/MacOS/Uninstall.sh | sudo bash
wget -qO- https://raw.githubusercontent.com/wave36762-glitch/CasaOS-Anywhere/refs/heads/MacOS/Uninstall.sh | sudo bash
bash Uninstall.sh
```

## Credits

CasaOS by IceWhale, Colima Docker and Brew

## Last Message

Go install and have fun!
