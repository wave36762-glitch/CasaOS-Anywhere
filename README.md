<div align="center">
  <img src="icon.ico" alt="Project Icon" width="1024" height="1024" />
</div>

# casaos-docker-install

Run [CasaOS](https://casaos.io) on Windows like any Linux distribution that can run Docker. It's a small install script
around [WSL](https://learn.microsoft.com/vi-vn/windows/wsl)

Works on **amd64** and **arm64**. Unofficial: not affiliated with IceWhale or Microsoft.

## Quick start

Requirements: WSL (the script installs it if missing), Docker, Curl, 

## Install Command Prompt (Administrator)
```bash
curl.exe -sL "https://raw.githubusercontent.com/wave36762-glitch/CasaOS-Anywhere/refs/heads/Windows/Install.bat" -o "%TEMP%\Install.bat" && call "%TEMP%\Install.bat" && del "%TEMP%\Install.bat"
Install.bat
```

## Install Powershel (Administrator)
```bash
curl.exe -sL "https://githubusercontent.com/wave36762-glitch/CasaOS-Anywhere/refs/heads/Windows/Install.bat" -o "$env:TEMP\Install.bat"; if ($?) { & "$env:TEMP\Install.bat" }; Remove-Item "$env:TEMP\Install.bat" -ErrorAction SilentlyContinue
.\Install.bat
```

## After install
Open`http://<your-ip>` or `http://localhost` if you are on the same machine.

## How it works

CasaOS runs in WSL and data is stored in /DATA inside Debian which is stored on drive C.

## Security

The script runs with administrator privileges but it's dependencies like WSL and Debian are safe to use.

## Uninstall Command Prompt (Administrator)
```bash
curl.exe -sL "https://raw.githubusercontent.com/wave36762-glitch/CasaOS-Anywhere/refs/heads/Windows/Uninstall.bat" -o "%TEMP%\Uninstall.bat" && call "%TEMP%\Uninstall.bat" && del "%TEMP%\Uninstall.bat"
Uninstall.bat
```

## Uninstall Powershel (Administrator)
```bash
curl.exe -sL "https://githubusercontent.com/wave36762-glitch/CasaOS-Anywhere/refs/heads/Windows/Uninstall.bat" -o "$env:TEMP\Uninstall.bat"; if ($?) { & "$env:TEMP\Uninstall.bat" }; Remove-Item "$env:TEMP\Uninstall.bat" -ErrorAction SilentlyContinue
.\Uninstall.bat
```

## Credits

CasaOS by IceWhale, Microsoft and Debian.

## Last message

Install and have fun!
