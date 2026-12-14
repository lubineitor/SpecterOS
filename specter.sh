#!/usr/bin/env bash

set -Eeuo pipefail
IFS=$'\n\t'

# ===== Información del proyecto =====

readonly APP_NAME="SpecterOS"
readonly APP_VERSION="1.0"
readonly APP_AUTHOR="Rubén Teijeiro"

# ===== Configuración visual =====

readonly BANNER_WIDTH=100
readonly DIAGNOSTIC_OPTION=18

# ===== Colores ANSI =====

readonly red="\033[1;31m"
readonly yellow="\033[1;33m"
readonly blue="\033[1;34m"
readonly mag="\033[1;35m"
readonly cya="\033[1;36m"
readonly gry="\033[1;90m"
readonly rst="\033[0m"

handle_signal() {
  local signal="$1"
  local exit_code="$2"

  printf '%b\n' "$rst" >&2

  printf '%b\n' \
    "${yellow}[!]${rst} Señal ${signal} recibida." \
    "${cya}Finalizando ${APP_NAME}.${rst}" >&2

  exit "$exit_code"
}

configure_signals() {
  trap 'handle_signal SIGINT 130' INT
  trap 'handle_signal SIGTERM 143' TERM
  trap 'handle_signal SIGHUP 129' HUP
}

check_privileges() {
  if ((EUID == 0)); then
    printf '%b\n' \
      "${red}[X]${rst} No se permite ejecutar ${APP_NAME} como root." \
      "${yellow}[*]${rst} Ejecuta el launcher con un usuario sin privilegios." \
      "${yellow}[*]${rst} No utilices sudo para iniciar SpecterOS." >&2

    return 1
  fi

  return 0
}

configure_path() {
  local remaining="${PATH:-}:"
  local entry
  local normalized=""
  local local_bin
  local discarded=0

  # Conservar únicamente rutas absolutas y no duplicadas.
  while [[ -n "$remaining" ]]; do
    entry="${remaining%%:*}"
    remaining="${remaining#*:}"

    if [[ -z "$entry" || "$entry" != /* ]]; then
      discarded=$((discarded + 1))
      continue
    fi

    case ":${normalized}:" in
      *":${entry}:"*)
        ;;
      *)
        normalized="${normalized:+${normalized}:}${entry}"
        ;;
    esac
  done

  if [[ -z "$normalized" ]]; then
    printf '%b\n' \
      "${red}[X]${rst} No existen rutas absolutas válidas en PATH." >&2

    return 1
  fi

  # Incorporar las herramientas locales del usuario.
  if [[ -n "${HOME:-}" && "$HOME" == /* ]]; then
    local_bin="${HOME}/.local/bin"

    if [[ -d "$local_bin" && "$local_bin" != *:* ]]; then
      case ":${normalized}:" in
        *":${local_bin}:"*)
          ;;
        *)
          normalized="${normalized}:${local_bin}"
          ;;
      esac
    fi
  fi

  export PATH="$normalized"

  if ((discarded > 0)); then
    printf '%b\n' \
      "${yellow}[!]${rst} Se han descartado ${discarded} entradas vacías o relativas de PATH." >&2
  fi

  return 0
}

need() {
  local binary="$1"

  type -P "$binary" >/dev/null 2>&1
}

quote_terminal_args() {
  local arg
  local quoted
  local result=''

  for arg in "$@"; do
    quoted=${arg//\'/\'\\\'\'}
    result+="${result:+ }'${quoted}'"
  done

  printf '%s' "$result"
}

run_terminal() {
  local title="$1"
  local guide="$2"
  local tilix_command

local env_bin

if ! env_bin=$(type -P env); then
  printf '%b\n' \
    "${red}[X]${rst} No se encuentra el ejecutable env." >&2

  return 1
fi

if [[ "$BASH" != /* || ! -x "$BASH" ]]; then
  printf '%b\n' \
    "${red}[X]${rst} La ruta del ejecutable Bash no es válida." >&2

  return 1
fi

local -a terminal_args=(
  "$env_bin"
  -u BASH_ENV
  -u ENV
  "$BASH"
  -c
  'printf "%s" "$1"; exec "$BASH" -i'
  specteros
  "$guide"
)

  # Intentar utilizar una terminal gráfica.
  if [[ -n "${DISPLAY:-}" || -n "${WAYLAND_DISPLAY:-}" ]]; then

    if command -v tilix >/dev/null 2>&1; then
      tilix_command=$(quote_terminal_args "${terminal_args[@]}")

      if [[ -n "${TILIX_ID:-}" ]]; then
        if tilix --action=session-add-right \
          -t "$title" -e "$tilix_command"; then
          return 0
        fi
      fi

      if tilix -t "$title" -e "$tilix_command"; then
        return 0
      fi

      printf '%b\n' \
        "${yellow}[!]${rst} No se pudo iniciar Tilix." >&2
    fi

    if command -v gnome-terminal >/dev/null 2>&1; then
      if gnome-terminal --title="$title" \
        -- "${terminal_args[@]}"; then
        return 0
      fi

      printf '%b\n' \
        "${yellow}[!]${rst} No se pudo iniciar GNOME Terminal." >&2
    fi
  fi

  # Comprobar la disponibilidad de una terminal interactiva.
  if [[ ! -t 0 || ! -t 1 ]]; then
    printf '%b\n' \
      "${red}[X]${rst} No hay una terminal interactiva disponible." >&2

    return 1
  fi

  # Utilizar la terminal actual como alternativa.
  printf '%b\n' \
    "${yellow}[*]${rst} Utilizando la terminal actual."

  if ! "${terminal_args[@]}"; then
    printf '%b\n' \
      "${red}[X]${rst} La sesión Bash ha finalizado con errores." >&2

    return 1
  fi

  return 0
}

clear_screen() {
  if [[ -t 1 && -n "${TERM:-}" && "${TERM:-}" != "dumb" ]] &&
     command -v clear >/dev/null 2>&1; then
    clear 2>/dev/null || true
  fi
}

print_separator() {
  printf '%*s\n' "$BANNER_WIDTH" '' | tr ' ' '~'
}

banner() {
  clear_screen
  print_separator

  printf '%b' "$red"

  cat <<'BANNER'
  _____ _____  ______ _____ _______ ______ _____   ____   _____
 / ____|  __ \|  ____/ ____|__   __|  ____|  __ \ / __ \ / ____|
 | (___| |__) | |__ | |       | |  | |__  | |__) | |  | | (___
  \___ \|  ___/|  __|| |       | |  |  __| |  _  /| |  | |\___ \
  ____) | |    | |___| |____   | |  | |____| | \ \| |__| |____) |
 |_____/|_|    |______\_____|  |_|  |______|_|  \_\\____/|_____/
BANNER

  printf '%b\n\n' "$rst"

  print_separator

  printf '%b\n' "${mag}[*] Proyecto        ${rst}${gry}: ${APP_NAME}${rst}"
  printf '%b\n' "${mag}[*] Autor           ${rst}${gry}: ${APP_AUTHOR}${rst}"
  printf '%b\n\n' "${mag}[*] Versión         ${rst}${gry}: ${APP_VERSION}${rst}"
}

# ===== Lanzadores de herramientas =====

show_tool_guide() {
  local title="$1"
  local examples="$2"
  local description="$3"
  local guide

  printf '%b\n' "${cya}${title}${rst}"

  printf -v guide '%s\n' \
    "======================================" \
    "$title" \
    "======================================" \
    "" \
    "Ejemplos:" \
    "$examples" \
    "" \
    "Guía rápida:" \
    "$description" \
    "" \
    "======================================" \
    "[*] Sesión Bash interactiva iniciada." \
    "[*] Escribe 'exit' para cerrar la sesión." \
    "======================================" \
    ""

  run_terminal "$title" "$guide"
}

tool_theharvester() {
  show_tool_guide \
    "theHarvester" \
    $'  theHarvester --help' \
    $'  Propósito: recopilar información sobre activos y dominios.\n  Cuándo usar: inventario de activos propios e investigaciones autorizadas.\n  Consulta la ayuda para conocer las fuentes y opciones disponibles.'
}

tool_sublist3r() {
  show_tool_guide \
    "Sublist3r" \
    $'  sublist3r --help' \
    $'  Propósito: enumerar subdominios.\n  Cuándo usar: inventario de dominios propios o autorizados.\n  Consulta la ayuda para conocer las opciones de configuración.'
}

tool_amass() {
  show_tool_guide \
    "Amass" \
    $'  amass -h' \
    $'  Propósito: descubrimiento y mapeo de activos externos.\n  Cuándo usar: gestión de superficies de exposición autorizadas.\n  Consulta la documentación de la versión instalada.'
}

tool_sherlock() {
  show_tool_guide \
    "Sherlock" \
    $'  sherlock --help' \
    $'  Propósito: localizar perfiles públicos asociados a nombres de usuario.\n  Cuándo usar: auditorías de la propia presencia digital y estudios autorizados.\n  Respeta la privacidad de terceros.'
}

tool_instaloader() {
  show_tool_guide \
    "Instaloader" \
    $'  instaloader --help' \
    $'  Propósito: consultar y descargar contenido de Instagram al que se tenga acceso legítimo.\n  Cuándo usar: archivado de contenido propio y análisis autorizado.\n  Respeta las restricciones de acceso y las condiciones de la plataforma.'
}

tool_exiftool() {
  show_tool_guide \
    "ExifTool" \
    $'  exiftool imagen.jpg\n  exiftool -json imagen.jpg' \
    $'  Propósito: leer y analizar metadatos de archivos multimedia.\n  Opciones clave: -a mostrar duplicados, -G agrupar, -json salida JSON.\n  Cuándo usar: análisis de metadatos de archivos propios o autorizados.'
}

tool_metagoofil() {
  show_tool_guide \
    "Metagoofil" \
    $'  metagoofil --help' \
    $'  Propósito: localizar documentos públicos para su posterior análisis.\n  Cuándo usar: auditorías de exposición documental de organizaciones propias o autorizadas.\n  Las funcionalidades disponibles dependen de la versión instalada.'
}

tool_spiderfoot() {
  show_tool_guide \
    "SpiderFoot" \
    $'  spiderfoot --help' \
    $'  Propósito: automatizar procesos de recopilación y correlación de información OSINT.\n  Cuándo usar: investigaciones autorizadas e inventario de activos propios.\n  Dispone de diferentes módulos y modalidades de ejecución según la instalación.'
}

tool_nmap() {
  show_tool_guide \
    "Nmap" \
    $'  nmap --help\n  nmap 127.0.0.1' \
    $'  Propósito: analizar hosts, puertos y servicios de red.\n  Cuándo usar: diagnóstico de redes propias y laboratorios autorizados.\n  Realiza reconocimiento activo únicamente sobre sistemas autorizados.'
}

tool_dnsrecon() {
  show_tool_guide \
    "DNSRecon" \
    $'  dnsrecon --help' \
    $'  Propósito: consultar y analizar información DNS.\n  Cuándo usar: auditoría de configuraciones DNS propias o autorizadas.\n  Consulta la ayuda para conocer los tipos de consulta disponibles.'
}

tool_dmitry() {
  show_tool_guide \
    "Dmitry" \
    $'  dmitry -h' \
    $'  Propósito: consultar información relacionada con dominios e infraestructura.\n  Cuándo usar: investigaciones de activos propios o autorizados.\n  Consulta la ayuda para conocer las funcionalidades disponibles.'
}

tool_webscrape() {
  show_tool_guide \
    "WebScrape" \
    $'  scrape --help' \
    $'  Propósito: extraer contenido HTML y texto de sitios web.\n  Cuándo usar: análisis de sitios propios o autorizados.\n  Respeta las condiciones de acceso y los límites de peticiones.'
}

tool_photon() {
  show_tool_guide \
    "Photon" \
    $'  photon --help' \
    $'  Propósito: realizar crawling y recopilar recursos web.\n  Cuándo usar: inventario de recursos de aplicaciones web propias o autorizadas.\n  Consulta la ayuda para conocer las opciones disponibles.'
}

tool_metabigor() {
  show_tool_guide \
    "Metabigor" \
    $'  metabigor --help' \
    $'  Propósito: consultar información relacionada con IP, ASN, dominios e infraestructura.\n  Cuándo usar: inventario de infraestructura propia y análisis autorizado de exposición externa.\n  Consulta la documentación de la versión instalada.'
}

tool_maigret() {
  show_tool_guide \
    "Maigret" \
    $'  maigret --help' \
    $'  Propósito: consultar perfiles públicos y generar informes OSINT.\n  Cuándo usar: auditorías de identidad digital autorizadas.\n  Consulta la documentación de la versión instalada.'
}

tool_holehe() {
  show_tool_guide \
    "Holehe" \
    $'  holehe --help' \
    $'  Propósito: comprobar la exposición de cuentas de correo electrónico.\n  Cuándo usar: auditorías de privacidad sobre cuentas propias o autorizadas.\n  Respeta la privacidad y las condiciones de uso de los servicios.'
}

tool_mediainfo() {
  show_tool_guide \
    "MediaInfo" \
    $'  mediainfo imagen.jpg\n  mediainfo video.mp4\n  mediainfo --Output=JSON video.mp4' \
    $'  Propósito: mostrar códecs, resolución, bitrates y metadatos técnicos.\n  Opciones clave: --Output=JSON, --Inform=plantilla, --Full.\n  Cuándo usar: análisis técnico de archivos multimedia.'
}


# ===== Menú =====

readonly -A TOOL_NAMES=(
  [1]="theHarvester"
  [2]="Sublist3r"
  [3]="Amass"
  [4]="Nmap"
  [5]="DNSRecon"
  [6]="Dmitry"
  [7]="Sherlock"
  [8]="Maigret"
  [9]="Holehe"
  [10]="Instaloader"
  [11]="WebScrape"
  [12]="Photon"
  [13]="SpiderFoot"
  [14]="Metagoofil"
  [15]="ExifTool"
  [16]="MediaInfo"
  [17]="Metabigor"
)

readonly -A TOOL_DESCRIPTIONS=(
  [1]="Recopila información sobre dominios y hosts"
  [2]="Enumeración de subdominios"
  [3]="Descubrimiento y mapeo de activos externos"
  [4]="Análisis de puertos y servicios de red"
  [5]="Recopilación de información DNS"
  [6]="Consulta de información sobre dominios e infraestructura"
  [7]="Consulta de perfiles públicos"
  [8]="Análisis autorizado de presencia digital"
  [9]="Auditoría de privacidad de cuentas de correo"
  [10]="Archivado autorizado de contenido de Instagram"
  [11]="Extracción de contenido de sitios web"
  [12]="Crawling e inventario de recursos web"
  [13]="Automatización de investigaciones OSINT"
  [14]="Localización de documentos públicos"
  [15]="Análisis de metadatos de archivos"
  [16]="Análisis técnico de archivos multimedia"
  [17]="Consulta de información sobre infraestructura"
)

readonly -A TOOL_HANDLERS=(
  [1]="tool_theharvester"
  [2]="tool_sublist3r"
  [3]="tool_amass"
  [4]="tool_nmap"
  [5]="tool_dnsrecon"
  [6]="tool_dmitry"
  [7]="tool_sherlock"
  [8]="tool_maigret"
  [9]="tool_holehe"
  [10]="tool_instaloader"
  [11]="tool_webscrape"
  [12]="tool_photon"
  [13]="tool_spiderfoot"
  [14]="tool_metagoofil"
  [15]="tool_exiftool"
  [16]="tool_mediainfo"
  [17]="tool_metabigor"
)

readonly -A TOOL_BINARIES=(
  [1]="theHarvester"
  [2]="sublist3r"
  [3]="amass"
  [4]="nmap"
  [5]="dnsrecon"
  [6]="dmitry"
  [7]="sherlock"
  [8]="maigret"
  [9]="holehe"
  [10]="instaloader"
  [11]="scrape"
  [12]="photon"
  [13]="spiderfoot"
  [14]="metagoofil"
  [15]="exiftool"
  [16]="mediainfo"
  [17]="metabigor"
)

check_dependencies() {
  local id
  local binary
  local installed=0
  local missing=0
  local total="${#TOOL_NAMES[@]}"

  print_separator
  printf '%b\n' "${cya}Diagnóstico de dependencias de ${APP_NAME}${rst}"
  print_separator

  printf 'Versión del launcher: %s\n' "$APP_VERSION"
  printf 'Versión de Bash: %s\n' "$BASH_VERSION"
  printf 'Sistema: %s\n\n' "$(uname -s)"

  for ((id = 1; id <= total; id++)); do
    binary="${TOOL_BINARIES[$id]}"

    if need "$binary"; then
      printf '%-18s [OK]     %s\n' \
        "${TOOL_NAMES[$id]}" "$binary"

      installed=$((installed + 1))
    else
      printf '%-18s %b[FALTA]%b  %s\n' \
        "${TOOL_NAMES[$id]}" "$red" "$rst" "$binary"

      missing=$((missing + 1))
    fi
  done

  printf '\n'
  print_separator

  printf 'Total de herramientas: %d\n' "$total"
  printf 'Disponibles:           %d\n' "$installed"
  printf 'No localizadas:        %d\n' "$missing"

  print_separator

  if ((missing > 0)); then
    printf '%b\n' \
      "${yellow}[!]${rst} Hay herramientas no disponibles en PATH."

    return 1
  fi

  printf '%b\n' \
    "${cya}[OK]${rst} Todas las dependencias están disponibles."

  return 0
}

print_tool_option() {
  local id="$1"

  printf '  %b[%s]%b %-15s — %s\n' \
    "$blue" \
    "$id" \
    "$rst" \
    "${TOOL_NAMES[$id]}" \
    "${TOOL_DESCRIPTIONS[$id]}"
}

print_category() {
  local title="$1"
  local id

  shift

  printf '%b\n' "${mag}» ${title}${rst}"

  for id in "$@"; do
    print_tool_option "$id"
  done

  printf '\n'
}

print_menu() {
  banner

  printf '%b\n' \
    "${gry}========================= Menú Principal (SpecterOS) =========================${rst}"

  print_category \
    "Correos / Dominios / Subdominios" \
    1 2 3 4 5 6

  print_category \
    "Usuarios / Perfiles (OSINT de cuentas)" \
    7 8 9 10

  print_category \
    "Rastreo Web / Crawling / Automatización" \
    11 12 13

  print_category \
    "Documentos / Metadatos / Multimedia" \
    14 15 16

  print_category \
    "Infraestructura / IP / OSINT de Redes" \
    17

  printf '%b\n' "${mag}» Sistema / Diagnóstico${rst}"

  printf '  %b[%s]%b %s\n' \
    "$blue" \
    "$DIAGNOSTIC_OPTION" \
    "$rst" \
    "Comprobar dependencias"

  printf '\n'
  printf '%b\n' "${blue}[0]${rst} Salir"
  printf '\nElige una opción [0-%s]: ' "$DIAGNOSTIC_OPTION"
}

wait_for_enter() {
  if [[ -t 0 && -t 1 ]]; then
    printf '\nPulsa ENTER para continuar...'
    IFS= read -r || true
  fi
}

check_tool_dependency() {
  local id="$1"
  local binary="${TOOL_BINARIES[$id]}"
  local name="${TOOL_NAMES[$id]}"

  if need "$binary"; then
    return 0
  fi

  printf '%b\n' \
    "${yellow}[!]${rst} El ejecutable de ${name} no está disponible en PATH." \
    "${yellow}[*]${rst} Ejecutable requerido: ${binary}" \
    "${yellow}[*]${rst} Puedes consultar la guía de todas formas." >&2

  return 1
}

dispatch_tool() {
  local option="$1"
  local handler

  if [[ ! "$option" =~ ^[1-9][0-9]?$ ]]; then
    printf '%b\n' \
      "${red}[X]${rst} Opción no válida." >&2
    return 1
  fi

  handler="${TOOL_HANDLERS[$option]:-}"

  if [[ -z "$handler" ]]; then
    printf '%b\n' \
      "${red}[X]${rst} Opción no válida." >&2
    return 1
  fi

  if ! declare -F "$handler" >/dev/null; then
    printf '%b\n' \
      "${red}[X]${rst} Función de herramienta no disponible." >&2
    return 2
  fi

  if ! check_tool_dependency "$option"; then
    wait_for_enter
  fi

  "$handler"
}

menu() {
  local option

  print_menu

  if ! IFS= read -r option; then
    printf '\n'
    exit 0
  fi

  if [[ "$option" == "0" ]]; then
    printf '%b\n' \
      "${cya}Gracias por utilizar ${APP_NAME}.${rst}"
    exit 0
  fi

  if [[ "$option" == "$DIAGNOSTIC_OPTION" ]]; then
    printf '\n'

    if ! check_dependencies; then
      printf '%b\n' \
        "${yellow}[!]${rst} El entorno presenta dependencias pendientes."
    fi

    wait_for_enter
    return 0
  fi

  if ! dispatch_tool "$option"; then
    wait_for_enter
  fi
}

print_help() {
  printf '%s\n' \
    "${APP_NAME} ${APP_VERSION}" \
    "" \
    "Launcher interactivo de herramientas OSINT." \
    "" \
    "Uso:" \
    "  ./specter.sh [opción]" \
    "" \
    "Opciones:" \
    "  Sin argumentos    Iniciar el menú interactivo." \
    "  --check           Comprobar dependencias." \
    "  -h, --help        Mostrar esta ayuda." \
    "  -v, --version     Mostrar la versión." \
    "" \
    "Códigos de salida:" \
    "  0      Ejecución correcta." \
    "  1      Dependencias no disponibles o error de ejecución." \
    "  2      Argumentos incorrectos." \
    "  129    Finalización mediante SIGHUP." \
    "  130    Interrupción mediante SIGINT." \
    "  143    Finalización mediante SIGTERM."
}

# ===== Punto de entrada =====

main() {
  if (($# > 1)); then
    printf '%b\n' \
      "${red}[X]${rst} Número de argumentos incorrecto." \
      "Consulta --help para conocer las opciones disponibles." >&2

    return 2
  fi

  if (($# == 0)); then
    check_privileges || return 1
    configure_signals
    configure_path || return 1

    while true; do
      menu
    done
  fi

  case "$1" in
    --check)
      check_privileges || return 1
      configure_signals
      configure_path || return 1
      check_dependencies
      ;;

    -h|--help)
      print_help
      ;;

    -v|--version)
      printf '%s %s\n' "$APP_NAME" "$APP_VERSION"
      ;;

    *)
      printf '%b\n' \
        "${red}[X]${rst} Argumento no reconocido." \
        "Consulta --help para conocer las opciones disponibles." >&2

      return 2
      ;;
  esac
}

main "$@"
