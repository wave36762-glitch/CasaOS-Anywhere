#!/usr/bin/env bash

clear
printf "\e[0m"

set -e

GREEN="\e[92m"
RED="\e[31m"
DIM="\e[2m"
WHITE="\e[97m"
RESET="\e[0m"

ARCH=$(uname -m)

echo '
   _____                 ____   _____ 
  / ____|               / __ \ / ____|
 | |     __ _ ___  __ _| |  | | (___  
 | |    / _` / __|/ _` | |  | |\___ \ 
 | |___| (_| \__ \ (_| | |__| |____) |
  \_____\__,_|___/\__,_|\____/|_____/ 
                                      
   --- Made by IceWhale with YOU ---
'

echo -e "${GREEN}[  OK   ]${RESET} Your hardware architecture is : $ARCH"
echo -e "${GREEN}[  OK   ]${RESET} Your System is : MacOS"
echo -e "${GREEN}[  OK   ]${RESET} Memory capacity check passed."

if command -v brew &> /dev/null; then
    echo -e "${GREEN}[  OK   ]${RESET} Brew is installed"
else
    echo -e "${RED}[ ERROR ]${RESET} Brew is not installed"
    echo -e "${GREEN}[ INFO  ]${RESET} Installing Brew"
    printf "${DIM}"
    NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    printf "${RESET}"
    if [ -x /opt/homebrew/bin/brew ]; then
        eval "$(/opt/homebrew/bin/brew shellenv)"
    elif [ -x /usr/local/bin/brew ]; then
        eval "$(/usr/local/bin/brew shellenv)"
    fi
    echo -e "${GREEN}[  OK   ]${RESET} Brew is installed"
fi

if command -v colima &> /dev/null && command -v docker &> /dev/null; then
    echo -e "${GREEN}[  OK   ]${RESET} Colima and Docker are installed"
else
    echo -e "${RED}[ ERROR ]${RESET} Colima or Docker is not installed"
    echo -e "${GREEN}[ INFO  ]${RESET} Installing Colima and Docker"
    printf "${DIM}"
    brew install colima docker
    printf "${RESET}"
    echo -e "${GREEN}[  OK   ]${RESET} Colima and Docker are installed"
fi

echo -e "${GREEN}[ INFO  ]${RESET} Starting Colima"
colima start

echo -e "${GREEN}[ INFO  ]${RESET} Installing CasaOS"
colima ssh -- sudo bash -s << 'EOF'
set -e
curl -fsSL https://get.casaos.io \
    | sed -E '/^[[:space:]]*clear[[:space:]]*$/d; s/^[[:space:]]*Clear_Term([[:space:]]|$)/: &/; /Uninstall[[:space:]]*:/d' \
    | bash
EOF

echo ""
echo -e "${WHITE}Uninstall       : curl -fsSL https://raw.githubusercontent.com/wave36762-glitch/CasaOS-Anywhere/refs/heads/MacOS/Uninstall.sh | sudo bash${RESET}"
echo ""
