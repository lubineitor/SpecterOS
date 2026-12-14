#!/usr/bin/env bash
set -Eeuo pipefail
IFS=$'\n\t'

red="\033[1;31m"; green="\033[1;32m"; yellow="\033[1;33m"; blue="\033[1;34m"; mag="\033[1;35m"; cya="\033[1;36m"; gry="\033[1;90m"; rst="\033[0m"

need() {
  command -v "$1" >/dev/null 2>&1 || { printf "%b\n" "${red}[X]${rst} Falta el binario ${yellow}$1${rst}."; return 1; }
}

run_tilix() {
  local cmd="$1"
  local title="${2:-OSINT}"

  if [ -z "${DISPLAY:-}" ]; then
    echo "[DEBUG] Sin DISPLAY, ejecutando en TTY: $cmd"
    bash -lc "$cmd"
    return
  fi

  if command -v tilix >/dev/null 2>&1; then
    if tilix --help 2>&1 | grep -q "session-add-right"; then
      echo "[DEBUG] Tilix con action session-add-right"
      tilix --action=session-add-right -t "$title" -e bash -lc "$cmd"
      return
    fi

    if tilix --help 2>&1 | grep -q -- "--new-tab"; then
      echo "[DEBUG] Tilix con --new-tab"
      tilix --new-tab -t "$title" -e bash -lc "$cmd"
      return
    fi

    echo "[DEBUG] Tilix sin flags conocidos; abriendo nueva ventana"
    tilix -t "$title" -e bash -lc "$cmd"
    return
  fi

  if command -v gnome-terminal >/dev/null 2>&1; then
    echo "[DEBUG] Usando gnome-terminal"
    gnome-terminal -- bash -lc "$cmd"
    return
  fi

  echo "[DEBUG] Sin Tilix ni gnome-terminal; ejecutando en TTY"
  bash -lc "$cmd"
}

pause(){ :; }

banner() {
  clear
  printf '%*s\n' 100 | tr ' ' '~'
  echo -e "${red}"
  echo '  _____ _____  ______ _____ _______ ______ _____   ____   _____  '
  echo ' / ____|  __ \|  ____/ ____|__   __|  ____|  __ \ / __ \ / ____| '
  echo ' | (___| |__) | |__ | |       | |  | |__  | |__) | |  | | (___   '
  echo ' \___ \|  ___/|  __|| |       | |  |  __| |  _  /| |  | |\___ \  '
  echo ' ____) | |    | |___| |____   | |  | |____| | \ \| |__| |____) | '
  echo '|_____/|_|    |______\_____|  |_|  |______|_|  \_\\____/|_____/  '                                                                    
  echo
  echo
  printf '%*s\n' 100 | tr ' ' '~'
  printf "%b\n" "${mag}[*] Script          ${rst}${gry}: SPECTER OS${rst}"
  printf "%b\n" "${mag}[*] Autor           ${rst}${gry}: Rubén Teijeiro${rst}"
  printf "%b\n" "${mag}[*] Versión         ${rst}${gry}: 1.0${rst}"
  printf "%b\n\n" "${mag}[*] Última mod.     ${rst}${gry}: $(date +%Y/%m/%d)${rst}"
}

# ===== Lanzadores de herramientas =====

tool_theharvester() {
  printf "%b\n" "${cya}TheHarvester${rst}\n"
  run_tilix 'export PATH="$HOME/.local/bin:$PATH"; \
    echo "======================================"; \
    echo "     TheHarvester    "; \
    echo "======================================"; echo; \
    echo "Ejemplos:"; \
    echo "  theHarvester -d google.com -b bing,duckduckgo"; \
    echo "  theHarvester -d facebook.com -l 200 -b google"; echo; \
    echo "Guia rapida:"; \
    echo "  Proposito: recopilar correos, subdominios, IPs y empleados desde buscadores."; \
    echo "  Opciones clave: -d dominio, -b motores, -l limite, -f salida.html, -s offset"; \
    echo "  Cuando usar: fase de reconocimiento pasivo de un dominio objetivo."; \
    bash -i' "TheHarvester"
}

tool_sublist3r(){
  printf "%b\n" "${cya}Sublist3r${rst}\n"
  run_tilix 'echo "======================================"; \
    echo "           Sublist3r   "; \
    echo "======================================"; echo; \
    echo "Ejemplos:"; \
    echo "  sublist3r -d google.com"; \
    echo "  sublist3r -d yahoo.com -o subdominios.txt"; echo; \
    echo "Guia rapida:"; \
    echo "  Proposito: enumerar subdominios usando multiples fuentes pasivas."; \
    echo "  Opciones clave: -d dominio, -o archivo, -t hilos, -b motor, -v verbose"; \
    echo "  Cuando usar: descubrimiento inicial de superficie de ataque."; \
    bash -i' "Sublist3r"
}

tool_amass(){
  printf "%b\n" "${cya}Amass${rst}\n"
  run_tilix 'echo "======================================"; \
    echo "                 Amass                "; \
    echo "======================================"; echo; \
    echo "Ejemplos:"; \
    echo "  amass enum -passive -d example.com"; \
    echo "  amass enum -active -d example.com -brute"; echo; \
    echo "Guia rapida:"; \
    echo "  Proposito: mapeo de activos externos, subdominios y relaciones."; \
    echo "  Modos: enum, intel, viz. Activo realiza resoluciones y pruebas adicionales."; \
    echo "  Opciones clave: -d dominio, -passive, -active, -brute, -oA prefijo"; \
    bash -i' "Amass"
}

tool_sherlock(){
  printf "%b\n" "${cya}Sherlock${rst}\n"
  run_tilix 'echo "======================================"; \
    echo "                Sherlock              "; \
    echo "======================================"; echo; \
    echo "Ejemplos:"; \
    echo "  sherlock user"; \
    echo "  sherlock user1 user2 --print-found"; echo; \
    echo "Guia rapida:"; \
    echo "  Proposito: buscar nombres de usuario en muchas plataformas."; \
    echo "  Opciones clave: --site, --output, --print-found, --timeout seg"; \
    echo "  Cuando usar: OSINT de alias y huella digital de usuarios."; \
    bash -i' "Sherlock"
}

tool_instaloader(){
  printf "%b\n" "${cya}Instaloader${rst}\n"
  run_tilix 'echo "======================================"; \
    echo "              Instaloader             "; \
    echo "======================================"; echo; \
    echo "Ejemplos:"; \
    echo "  instaloader profile <usuario>"; \
    echo "  instaloader --stories --highlights <usuario>"; echo; \
    echo "Guia rapida:"; \
    echo "  Proposito: descargar perfiles, publicaciones, stories y metadatos de Instagram."; \
    echo "  Opciones clave: --login user, --stories, --highlights, --comments, --no-videos"; \
    bash -i' "Instaloader"
}

tool_exiftool(){
  printf "%b\n" "${cya}ExifTool${rst}\n"
  run_tilix 'echo "======================================"; \
    echo "                ExifTool              "; \
    echo "======================================"; echo; \
    echo "Ejemplos:"; \
    echo "  exiftool imagen.jpg"; \
    echo "  exiftool -all= imagen.jpg"; echo; \
    echo "Guia rapida:"; \
    echo "  Proposito: leer y editar metadatos de archivos multimedia."; \
    echo "  Opciones clave: -a mostrar duplicados, -G agrupar, -json salida JSON, -all= limpiar"; \
    bash -i' "ExifTool"
}

tool_metagoofil(){
  printf "%b\n" "${cya}Metagoofil${rst}\n"
  run_tilix 'echo "======================================"; \
    echo "               Metagoofil             "; \
    echo "======================================"; echo; \
    echo "Ejemplos:"; \
    echo "  metagoofil -d mit.edu -t pdf,doc,ppt -l 50 -n 100 -o resul -f resul.html"; \
    echo "  metagoofil -d example.com -t xls,docx -l 20 -n 50 -o meta -f meta.html"; echo; \
    echo "Guia rapida:"; \
    echo "  Proposito: buscar documentos publicos de un dominio y extraer metadatos."; \
    echo "  Opciones clave: -d dominio, -t tipos, -l limites, -n descargas, -o dir, -f reporte"; \
    bash -i' "Metagoofil"
}

tool_spiderfoot(){
  printf "%b\n" "${cya}SpiderFoot${rst}\n"
  run_tilix 'echo "======================================"; \
    echo "               SpiderFoot             "; \
    echo "======================================"; echo; \
    echo "Ejemplos:"; \
    echo "  spiderfoot -s example.com -o osu > result.csv"; \
    echo "Guia rapida:"; \
    echo "  Proposito: automatizar OSINT con cientos de módulos."; \
    echo "  Modos: CLI o interfaz web con perfiles de escaneo."; \
    bash -i' "SpiderFoot"
}

tool_nmap(){
  printf "%b\n" "${cya}Nmap${rst}\n"
  run_tilix 'echo "======================================"; \
    echo "                 Nmap                "; \
    echo "======================================"; echo; \
    echo "Ejemplos:"; \
    echo "  nmap example.com"; \
    echo "  nmap -sV -T4 -A -Pn example.com"; \
    echo "  nmap -p- -T4 192.168.0.1"; echo; \
    echo "Guia rapida:"; \
    echo "  Proposito: escaneo de puertos, servicios y deteccion de SO."; \
    echo "  Opciones clave: -sV version, -A scripts y traceroute, -Pn sin ping, -p rangos"; \
    bash -i' "Nmap"
}

tool_dnsrecon(){
  printf "%b\n" "${cya}DNSRecon${rst}\n"
  run_tilix 'echo "======================================"; \
    echo "                DNSRecon              "; \
    echo "======================================"; echo; \
    echo "Ejemplos:"; \
    echo "  dnsrecon -d example.com"; \
    echo "  dnsrecon -d example.com -a -t std,srv"; echo; \
    echo "Guia rapida:"; \
    echo "  Proposito: enumeracion DNS, transferencias AXFR, registros y zonas."; \
    echo "  Opciones clave: -d dominio, -t tipos, -a todo, -D wordlist, -n servidor"; \
    bash -i' "DNSRecon"
}

tool_dmitry(){
  printf "%b\n" "${cya}Dmitry${rst}\n"
  run_tilix 'echo "======================================"; \
    echo "                 Dmitry               "; \
    echo "======================================"; echo; \
    echo "Ejemplos:"; \
    echo "  dmitry example.com"; \
    echo "  dmitry -winsepo example.com"; echo; \
    echo "Guia rapida:"; \
    echo "  Proposito: informacion WHOIS, puertos, emails y subdominios basicos."; \
    echo "  Opciones clave: -w whois, -i whois IP, -n netcraft, -s subdom, -e emails, -p puertos"; \
    bash -i' "Dmitry"
}

tool_webscrape(){
  printf "%b\n" "${cya}WebScrape${rst}\n"
  run_tilix 'echo "======================================"; \
    echo "               WebScrape              "; \
    echo "======================================"; echo; \
    echo "Ejemplos:"; \
    echo "  scrape campusciberseguridad.com"; \
    echo "  scrape https://example.com -o salida.txt"; echo; \
    echo "Guia rapida:"; \
    echo "  Proposito: extraer contenido HTML y texto de sitios web."; \
    echo "  Opciones clave: -o salida, -u user-agent, -r respetar robots, -d delay"; \
    bash -i' "WebScrape"
}

tool_photon(){
  printf "%b\n" "${cya}Photon${rst}\n"
  run_tilix 'echo "======================================"; \
    echo "                 Photon               "; \
    echo "======================================"; echo; \
    echo "Ejemplos:"; \
    echo "  photon -u google.com"; \
    echo "  photon -u example.com -o output"; echo; \
    echo "Guia rapida:"; \
    echo "  Proposito: crawler OSINT que recolecta URLs, archivos, endpoints y mas."; \
    echo "  Opciones clave: -u objetivo, -o dir, -l profundidad, -t hilos, --wayback"; \
    bash -i' "Photon"
}

tool_metabigor(){
  printf "%b\n" "${cya}Metabigor${rst}\n"
  run_tilix 'echo "======================================"; \
    echo "               Metabigor              "; \
    echo "======================================"; echo; \
    echo "Ejemplos:"; \
    echo "  metabigor usuario"; \
    echo "  metabigor -e example.com"; echo; \
    echo "Guia rapida:"; \
    echo "  Proposito: OSINT de IP, ASN y dominios desde multiples fuentes."; \
    echo "  Opciones clave: -e empresa o dominio, -i ip, -a asn, -oA prefijo salida"; \
    bash -i' "Metabigor"
}

tool_maigret(){
  printf "%b\n" "${cya}Maigret${rst}\n"
  run_tilix 'echo "======================================"; \
    echo "                 Maigret              "; \
    echo "======================================"; echo; \
    echo "Ejemplos:"; \
    echo "  maigret usuario"; \
    echo "  maigret usuario -j -a -d reports"; echo; \
    echo "Guia rapida:"; \
    echo "  Proposito: perfilado OSINT de usuarios en cientos de sitios."; \
    echo "  Opciones clave: -a intenso, -j json, -d directorio, --top-sites n, --csv"; \
    bash -i' "Maigret"
}

tool_holehe(){
  printf "%b\n" "${cya}Holehe${rst}\n"
  run_tilix 'echo "======================================"; \
    echo "                 Holehe               "; \
    echo "======================================"; echo; \
    echo "Ejemplos:"; \
    echo "  holehe example@gmail.com"; \
    echo "  holehe -e emails.txt"; echo; \
    echo "Guia rapida:"; \
    echo "  Proposito: comprobar si un email esta registrado en servicios populares."; \
    echo "  Opciones clave: -e fichero de emails, --only sites, --no-color"; \
    bash -i' "Holehe"
}

tool_mediainfo(){
  printf "%b\n" "${cya}MediaInfo${rst}\n"
  run_tilix 'echo "======================================"; \
    echo "                MediaInfo             "; \
    echo "======================================"; echo; \
    echo "Ejemplos:"; \
    echo "  mediainfo image.jpg"; \
    echo "  mediainfo video.mp4"; echo; \
    echo "Guia rapida:"; \
    echo "  Proposito: mostrar codecs, resolucion, bitrates y metadatos tecnicos."; \
    echo "  Opciones clave: --Output=JSON, --Inform=plantilla, --Full"; \
    bash -i' "MediaInfo"
}


# ===== Menú =====
menu(){
  banner
  printf "%b\n" "${gry}========================= Menú Principal (SpecterOS) =========================${rst}"

  # ── Correos / Dominios / Subdominios
  printf "%b\n" "${mag}» Correos / Dominios / Subdominios${rst}"
  printf "%b\n" "  ${blue}[1]${rst} theHarvester   — Recolecta emails, dominios y hosts desde fuentes públicas"
  printf "%b\n" "  ${blue}[2]${rst} Sublist3r      — Enumeración rápida de subdominios"
  printf "%b\n" "  ${blue}[3]${rst} Amass          — Reconocimiento pasivo y activo de dominios"
  printf "%b\n" "  ${blue}[4]${rst} Nmap           — Escaneo de puertos, servicios y versiones"
  printf "%b\n" "  ${blue}[5]${rst} DNSRecon       — Recolección de información DNS"
  printf "%b\n" "  ${blue}[6]${rst} Dmitry         — Herramienta todo-en-uno de WHOIS, emails y subdominios"

  echo

  # ── Usuarios / Perfiles
  printf "%b\n" "${mag}» Usuarios / Perfiles (OSINT de cuentas)${rst}"
  printf "%b\n" "  ${blue}[7]${rst} Sherlock       — Busca perfiles de usuario por nickname en redes sociales"
  printf "%b\n" "  ${blue}[8]${rst} Maigret        — Informe detallado de usuarios en múltiples plataformas"
  printf "%b\n" "  ${blue}[9]${rst} Holehe         — Verifica si un correo está asociado a servicios conocidos"
  printf "%b\n" "  ${blue}[10]${rst} Instaloader    — Descarga perfiles de Instagram (posts, stories, etc.)"

  echo

  # ── Rastreo Web / Crawling / Automatización
  printf "%b\n" "${mag}» Rastreo Web / Crawling / Automatización${rst}"
  printf "%b\n" "  ${blue}[11]${rst} WebScrape      — Extrae contenido HTML y enlaces de sitios web"
  printf "%b\n" "  ${blue}[12]${rst} Photon         — Crawler OSINT que descubre endpoints ocultos"
  printf "%b\n" "  ${blue}[13]${rst} SpiderFoot     — Framework OSINT automatizado (interfaz web disponible)"

  echo

  # ── Documentos / Metadatos / Multimedia
  printf "%b\n" "${mag}» Documentos / Metadatos / Multimedia${rst}"
  printf "%b\n" "  ${blue}[14]${rst} Metagoofil     — Busca y descarga documentos públicos de un dominio"
  printf "%b\n" "  ${blue}[15]${rst} ExifTool       — Analiza metadatos incrustados en archivos multimedia"
  printf "%b\n" "  ${blue}[16]${rst} MediaInfo      — Muestra detalles técnicos de archivos de audio/video"

  echo

  # ── Infraestructura / IP / OSINT de Redes
  printf "%b\n" "${mag}» Infraestructura / IP / OSINT de Redes${rst}"
  printf "%b\n" "  ${blue}[17]${rst} Metabigor      — Consulta datos OSINT sobre IPs, dominios y rangos"

  echo
  printf "%b\n" "${blue}[0]${rst} Salir"
  printf "\nElige una opción [0-17]: "
  read -r op
  case "${op}" in
    1) tool_theharvester ;;
    2) tool_sublist3r ;;
    3) tool_amass ;;
    4) tool_nmap ;;
    5) tool_dnsrecon ;;
    6) tool_dmitry ;;
    7) tool_sherlock ;;
    8) tool_maigret ;;
    9) tool_holehe ;;
    10) tool_instaloader ;;
    11) tool_webscrape ;;
    12) tool_photon ;;
    13) tool_spiderfoot ;;
    14) tool_metagoofil ;;
    15) tool_exiftool ;;
    16) tool_mediainfo ;;
    17) tool_metabigor ;;
    0) printf "%b\n" ; exit 0 ;;
    *) printf "%b\n" "${red}[X]${rst} Opción no válida" ;;
  esac
}


while true; do menu; done
