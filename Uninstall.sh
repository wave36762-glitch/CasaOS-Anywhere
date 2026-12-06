#!/usr/bin/env bash

clear
printf "\e[0m"

set -e

GREEN="\e[92m"
RED="\e[31m"
DIM="\e[2m"
WHITE="\e[97m"
RESET="\e[0m"

echo '
   _____                 ____   _____ 
  / ____|               / __ \ / ____|
 | |     __ _ ___  __ _| |  | | (___  
 | |    / _` / __|/ _` | |  | |\___ \ 
 | |___| (_| \__ \ (_| | |__| |____) |
  \_____\__,_|___/\__,_|\____/|_____/ 
                                      
   --- Made by IceWhale with YOU ---
'

if command -v colima &> /dev/null && command -v docker &> /dev/null; then
    echo -e "${GREEN}[  OK   ]${RESET} Colima and Docker are installed"
else
    echo -e "${RED}[ ERROR ]${RESET} Colima or Docker is not installed"
    exit 1
fi

echo -e "${GREEN}[ INFO  ]${RESET} Connecting to Colima Docker"
colima start
docker context use colima >/dev/null 2>&1 || true

echo -e "${GREEN}[ INFO  ]${RESET} Running CasaOS official uninstall"
colima ssh -t -- bash -c '
    curl -fsSL https://get.casaos.io/uninstall.sh \
        | sed -E "/^[[:space:]]*clear[[:space:]]*$/d; s/^[[:space:]]*Clear_Term([[:space:]]|$)/: &/; s/\x1b\[[0-9;?]*[HJ]//g" \
        > /tmp/casaos-uninstall.sh
    sudo bash /tmp/casaos-uninstall.sh
    rm -f /tmp/casaos-uninstall.sh
'

echo ""
read -r -p "Remove Colima and Docker? [y/N]: " remove_colima < /dev/tty
if [[ "$remove_colima" =~ ^[Yy]$ ]]; then
    echo -e "${GREEN}[ INFO  ]${RESET} Removing Colima and Docker"
    printf "${DIM}"
    colima stop >/dev/null 2>&1 || true
    colima delete -f >/dev/null 2>&1 || true
    brew uninstall --zap colima docker >/dev/null 2>&1 || brew uninstall colima docker
    printf "${RESET}"
    echo -e "${GREEN}[  OK   ]${RESET} Colima and Docker removed"
else
    echo -e "${GREEN}[  OK   ]${RESET} Keeping Colima and Docker"
fi

if command -v brew &> /dev/null; then
    read -r -p "Remove Brew? [y/N]: " remove_brew < /dev/tty
    if [[ "$remove_brew" =~ ^[Yy]$ ]]; then
        echo -e "${GREEN}[ INFO  ]${RESET} Removing Brew"
        printf "${DIM}"
        NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/uninstall.sh)"
        printf "${RESET}"
        echo -e "${GREEN}[  OK   ]${RESET} Brew removed"
    else
        echo -e "${GREEN}[  OK   ]${RESET} Keeping Brew"
    fi
fi

echo ""
echo -e "${GREEN}──────────────────────────────────────────────────────${RESET}"
echo "CasaOS uninstallation completed."
echo -e "${GREEN}──────────────────────────────────────────────────────${RESET}"
echo -e "${DIM}"
echo "CasaOS Project  : https://github.com/IceWhaleTech/CasaOS"
echo "CasaOS Team     : https://github.com/IceWhaleTech/CasaOS#maintainers"
echo "CasaOS Discord  : https://discord.gg/knqAbbBbeX"
echo "Website         : https://www.casaos.io"
echo "Online Demo     : http://demo.casaos.io"
echo "Special Thanks  : Sabitech  Cp0204"
echo -e "${RESET}"
echo -e "${WHITE}Reinstall       : curl -fsSL https://raw.githubusercontent.com/wave36762-glitch/CasaOS-Anywhere/refs/heads/MacOS/Install.sh | sudo bash${RESET}"
echo ""
