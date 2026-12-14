<div align="center">

# SpecterOS

**OSINT · Linux · Bash · Cybersecurity**

Entorno virtualizado para investigación y aprendizaje OSINT.

![Ubuntu](https://img.shields.io/badge/Ubuntu-22.04%20LTS-E95420?style=for-the-badge&logo=ubuntu&logoColor=white)
![Bash](https://img.shields.io/badge/Bash-Shell-38761D?style=for-the-badge&logo=gnubash&logoColor=white)
![OSINT](https://img.shields.io/badge/OSINT-Research-334155?style=for-the-badge)
[![License](https://img.shields.io/badge/License-MIT-475569?style=for-the-badge)](LICENSE)
[![Security](https://img.shields.io/badge/Security-Policy-1D4ED8?style=for-the-badge)](SECURITY.md)

**Español** · [English](README.en.md)

[Descarga](#descarga-e-instalación) ·
[Launcher](#specteros-launcher) ·
[Herramientas](#herramientas-incluidas) ·
[Arquitectura](#arquitectura-del-proyecto) ·
[Seguridad](#seguridad-del-launcher)

</div>

**SpecterOS** es un entorno virtualizado basado en **Ubuntu 22.04.5 LTS** diseñado para centralizar herramientas, recursos y utilidades utilizadas durante investigaciones de **Open Source Intelligence (OSINT)**.

El proyecto combina un entorno Linux preconfigurado con herramientas OSINT, recursos web especializados y un **launcher interactivo desarrollado en Bash** que presenta guías rápidas y abre una sesión de terminal para utilizar las herramientas manualmente.

Su objetivo es reducir el tiempo dedicado a preparar el entorno para poder centrarlo en la investigación, el análisis y el aprendizaje.

---

## Vista general

![Escritorio de SpecterOS](images/escritorio.png)

---

## Contenido

<details>
<summary><strong>Consultar el índice completo</strong></summary>

- [Objetivo](#objetivo)
- [Características](#características)
- [SpecterOS Launcher](#specteros-launcher)
- [Herramientas incluidas](#herramientas-incluidas)
- [Recursos web](#recursos-web)
- [Navegadores](#navegadores)
- [Aplicaciones adicionales](#aplicaciones-adicionales)
- [Uso del launcher](#uso-del-launcher)
- [Diagnóstico de dependencias](#diagnóstico-de-dependencias)
- [Descarga e instalación](#descarga-e-instalación)
- [Casos de uso](#casos-de-uso)
- [Tecnologías](#tecnologías)
- [Arquitectura del proyecto](#arquitectura-del-proyecto)
- [Estructura del repositorio](#estructura-del-repositorio)
- [Filosofía del proyecto](#filosofía-del-proyecto)
- [Seguridad del launcher](#seguridad-del-launcher)
- [Uso responsable](#uso-responsable)
- [Herramientas de terceros](#herramientas-de-terceros)
- [Licencia](#licencia)
- [Autor](#autor)
- [Sobre SpecterOS](#sobre-specteros)

</details>
---

## Objetivo

Durante una investigación OSINT es habitual utilizar múltiples herramientas, buscadores, servicios web y utilidades procedentes de diferentes fuentes.

**SpecterOS busca reducir esa fragmentación proporcionando un entorno centralizado y preparado para investigar.**

El proyecto está orientado principalmente a tareas relacionadas con:

- Investigación de dominios y subdominios
- Recopilación de información pública
- Investigación de direcciones IP
- Análisis de infraestructura
- Investigación de nombres de usuario
- Investigación de direcciones de correo electrónico
- Análisis de metadatos
- Crawling de sitios web
- Investigación de redes sociales
- Análisis de archivos multimedia
- Automatización de tareas OSINT

SpecterOS está concebido principalmente como un **entorno de aprendizaje, laboratorio e investigación**.

---

## Características

- Basado en **Ubuntu 22.04.5 LTS**
- Distribuido como máquina virtual `.ova`
- Entorno preparado para investigaciones OSINT
- Herramientas CLI organizadas por categorías
- Recursos web y marcadores especializados
- Firefox y Tor Browser
- Herramientas para dominios, usuarios, correos, metadatos e infraestructura
- Launcher interactivo desarrollado en **Bash**
- Guías rápidas integradas para las herramientas
- Ejemplos y parámetros habituales desde el propio launcher
- Entorno preparado para aprendizaje y laboratorio
- Diagnóstico de disponibilidad de las 17 herramientas.
- Comprobación individual de dependencias.
- Consulta de guías incluso cuando las herramientas no están instaladas.
- Configuración automática de `$HOME/.local/bin` cuando está disponible.
- Compatibilidad prevista con sesiones gráficas X11 y Wayland.
- Gestión de terminales mediante Tilix, GNOME Terminal y la terminal actual.
- Validación de entradas y recuperación ante errores de selección.
- Interfaz CLI con validación estricta de argumentos.
- Separación entre datos e instrucciones ejecutables.
- Normalización del PATH y eliminación de rutas relativas.
- Protección del entorno de inicialización de los procesos Bash hijos.
- Restricción de ejecución como root.
- Gestión controlada de señales del sistema.
- Códigos de salida documentados para automatización.

---

## SpecterOS Launcher

Uno de los principales componentes del proyecto es el **launcher interactivo de SpecterOS**, desarrollado en **Bash**.

El launcher centraliza el acceso a las principales herramientas disponibles en el entorno y las organiza según su finalidad.

![Launcher de SpecterOS](images/launcher.png)

Actualmente ofrece **17 entradas de herramientas**, organizadas en cinco categorías:

### Catálogo de herramientas

| Categoría | Herramientas |
|---|:---:|
| Correos, dominios y subdominios | 6 |
| Usuarios y perfiles | 4 |
| Rastreo web y automatización | 3 |
| Documentos y metadatos | 3 |
| Infraestructura e IP | 1 |
| **Total** | **17** |

[Consultar el catálogo de herramientas](#herramientas-incluidas)

Al seleccionar una entrada, el launcher comprueba si el ejecutable está disponible en el PATH, muestra una advertencia si no lo encuentra, presenta una guía rápida y abre una sesión interactiva de Bash cuando existe una terminal adecuada. No ejecuta automáticamente los ejemplos.

Para cada utilidad proporciona información como:

- Propósito de la herramienta
- Ejemplos básicos
- Opciones habituales
- Contexto recomendado de uso

De esta forma, SpecterOS puede utilizarse tanto como **entorno de investigación** como herramienta de **aprendizaje práctico de OSINT**.

---

## Herramientas incluidas

El launcher incluye guías de **17 herramientas principales**. Su disponibilidad efectiva y las opciones de cada comando dependen de la instalación y de la versión incluida en la máquina virtual.

### Dominios, subdominios e infraestructura

| Herramienta | Función |
|---|---|
| **theHarvester** | Recopilación de correos, hosts, direcciones IP y subdominios utilizando fuentes públicas |
| **Sublist3r** | Enumeración de subdominios utilizando múltiples fuentes |
| **Amass** | Descubrimiento de activos, subdominios y análisis de superficies externas |
| **Nmap** | Análisis de hosts, puertos y servicios de red |
| **DNSRecon** | Enumeración y análisis de información DNS |
| **Dmitry** | Recopilación de información pública sobre dominios y direcciones IP |

### Usuarios y perfiles

| Herramienta | Función |
|---|---|
| **Sherlock** | Búsqueda de nombres de usuario en múltiples plataformas |
| **Maigret** | Investigación de nombres de usuario y generación de informes |
| **Holehe** | Comprobación de presencia de direcciones de correo en diferentes servicios |
| **Instaloader** | Recopilación de información pública disponible en Instagram |

### Rastreo web y automatización

| Herramienta | Función |
|---|---|
| **WebScrape** | Extracción de contenido y datos disponibles en sitios web |
| **Photon** | Crawling y recopilación de URLs, endpoints y archivos |
| **SpiderFoot** | Automatización de procesos de recopilación y correlación OSINT |

### Documentos y metadatos

| Herramienta | Función |
|---|---|
| **Metagoofil** | Localización de documentos públicos y análisis de sus metadatos |
| **ExifTool** | Lectura y análisis de metadatos de múltiples formatos de archivo |
| **MediaInfo** | Obtención de información técnica y metadatos de archivos multimedia |

### Infraestructura e IP

| Herramienta | Función |
|---|---|
| **Metabigor** | Investigación de información relacionada con IP, ASN, dominios e infraestructura |

### Ejemplo de uso

![Ejemplo de herramienta ejecutándose en SpecterOS](images/ejemploHerramienta.png)

> Utiliza datos ficticios, sistemas propios o entornos autorizados para reproducir los ejemplos.

---

## Recursos web

Además de las herramientas instaladas, SpecterOS incorpora una colección organizada de recursos web utilizados durante investigaciones OSINT.

Los recursos se encuentran agrupados por diferentes categorías.

### Recursos organizados en Firefox

![Recursos OSINT en Firefox](images/firefox.png)

<details>
<summary><strong>Consultar todos los recursos OSINT</strong></summary>

### Correo electrónico

Entre otros:

- Email Header Analyzer
- Have I Been Pwned
- Hunter
- LeakCheck
- Verify Email Addresses
- VoilaNorbert

### Dominios y páginas web

Entre otros:

- CentralOps
- DNSlytics
- DomainTools WHOIS
- ICANN Lookup
- Intelligence X
- Internet Archive
- Netcraft
- Robtex
- urlscan.io
- URLVoid
- ViewDNS
- ZoomEye

### Geolocalización

Recursos relacionados con:

- Geolocalización
- Análisis solar
- Seguimiento de vuelos
- Información relacionada con direcciones IP

### Direcciones IP

Recursos para consultar información relacionada con:

- Reputación
- ASN
- Infraestructura
- DNS
- Información pública de red

### Multimedia

Herramientas web orientadas a:

- Búsqueda inversa de imágenes
- Análisis forense de imágenes
- Comparación de archivos
- Extracción de metadatos

### Redes sociales y nombres de usuario

Recursos orientados a:

- Investigación de nombres de usuario
- Identificación de perfiles públicos
- Análisis de presencia digital
- Investigación de redes sociales

### Teléfonos

Recursos destinados a consultar información pública relacionada con:

- Numeración
- Operadores
- Directorios
- Información asociada a números telefónicos

</details>

---

## Navegadores

SpecterOS incorpora dos navegadores principales.

### Mozilla Firefox

Configurado con recursos y marcadores relacionados con investigación OSINT.

### Tor Browser

Disponible como alternativa para determinados escenarios de navegación e investigación.

---

## Aplicaciones adicionales

Además de las herramientas específicamente relacionadas con OSINT, el entorno incorpora diferentes utilidades de apoyo.

Entre ellas:

- Google Earth
- KeePassX
- LibreOffice
- VLC
- Shotwell
- Tilix
- Utilidades para gestión y análisis de archivos

---

## Uso del launcher

El código fuente del launcher está disponible en este repositorio:

```text
specter.sh
```

Para ejecutar el script desde Linux con Bash, abre una terminal y sitúate en el directorio del repositorio. No requiere permisos de administrador para iniciar el menú:

```bash
chmod +x specter.sh
./specter.sh
```

El script no instala las herramientas ni sus dependencias. Dentro del entorno SpecterOS, está diseñado para utilizar las herramientas preinstaladas. Fuera de la máquina virtual, tendrás que disponer de las utilidades que quieras utilizar.

El launcher utiliza Tilix si hay una sesión gráfica compatible; si no está disponible, intenta usar GNOME Terminal. Sin entorno gráfico o sin estos emuladores, utiliza la terminal actual.

Al iniciarlo se muestra un menú similar al siguiente:

<details>
<summary><strong>Ver menú completo de SpecterOS</strong></summary>

```text
========================= SpecterOS =========================

» Correos / Dominios / Subdominios

  [1]  theHarvester
  [2]  Sublist3r
  [3]  Amass
  [4]  Nmap
  [5]  DNSRecon
  [6]  Dmitry

» Usuarios / Perfiles

  [7]  Sherlock
  [8]  Maigret
  [9]  Holehe
  [10] Instaloader

» Rastreo Web / Crawling / Automatización

  [11] WebScrape
  [12] Photon
  [13] SpiderFoot

» Documentos / Metadatos / Multimedia

  [14] Metagoofil
  [15] ExifTool
  [16] MediaInfo

» Infraestructura / IP

  [17] Metabigor

» Sistema / Diagnóstico

  [18] Comprobar dependencias

  [0] Salir
```

</details>

Al seleccionar una herramienta, el launcher muestra información básica relacionada con:

```text
Propósito
    │
    ├── Ejemplos
    ├── Parámetros habituales
    └── Contexto de uso
```

Después de mostrar la guía, el launcher abre Bash cuando existe una terminal adecuada para que introduzcas tus propios comandos. Los ejemplos se muestran como texto y no se ejecutan automáticamente. Algunas operaciones pueden requerir autorización expresa o permisos adicionales.

### Interfaz de línea de comandos

SpecterOS proporciona diferentes modalidades de ejecución:

```bash
./specter.sh
./specter.sh --check
./specter.sh --help
./specter.sh --version
```

| Argumento | Descripción |
|---|---|
| Sin argumentos | Inicia el menú interactivo. |
| `--check` | Comprueba las dependencias. |
| `-h`, `--help` | Muestra la ayuda. |
| `-v`, `--version` | Muestra la versión del launcher. |

Los argumentos desconocidos y las combinaciones de múltiples
argumentos se rechazan explícitamente.

### Códigos de salida del diagnóstico

| Código | Significado |
|---|---|
| `0` | Ejecución correcta. |
| `1` | Dependencias no disponibles o error de ejecución. |
| `2` | Argumentos incorrectos. |
| `129` | Finalización mediante SIGHUP. |
| `130` | Interrupción mediante SIGINT. |
| `143` | Finalización mediante SIGTERM. |

---

## Diagnóstico de dependencias

SpecterOS incorpora un sistema de diagnóstico que permite comprobar la
disponibilidad de los ejecutables asociados a las 17 herramientas del
launcher sin ejecutarlas ni realizar conexiones externas.

### Diagnóstico desde la línea de comandos

```bash
./specter.sh --check
```

También puede ejecutarse mediante Bash:

```bash
bash specter.sh --check
```

El diagnóstico proporciona información sobre:

- Versión del launcher.
- Versión de Bash.
- Sistema operativo.
- Ejecutables disponibles en el PATH.
- Ejecutables no localizados.
- Resumen del estado de las dependencias.

### Diagnóstico desde el menú interactivo

Selecciona la opción:

```text
[18] Comprobar dependencias
```

El launcher mostrará el estado de las herramientas y permitirá regresar
al menú principal.

### Códigos de salida

| Código | Significado |
|---|---|
| `0` | Todos los ejecutables requeridos están disponibles. |
| `1` | Uno o más ejecutables no se encuentran en el PATH. |

### Comprobación individual

Al seleccionar una herramienta, SpecterOS comprueba si su ejecutable
está disponible.

Si no se encuentra, muestra una advertencia, pero permite consultar
igualmente su guía y acceder a una sesión Bash interactiva cuando existe
una terminal adecuada.

### Configuración del PATH

El launcher comprueba la existencia del directorio `$HOME/.local/bin`
y lo incorpora al PATH del proceso cuando es necesario.

Esta configuración:

- Conserva las rutas absolutas existentes.
- Evita introducir rutas duplicadas.
- No modifica permanentemente la configuración del sistema.
- No instala herramientas automáticamente.

> [!NOTE]
> El diagnóstico comprueba la disponibilidad de los ejecutables,
> pero no verifica sus versiones, integridad ni funcionamiento.
> La disponibilidad de las herramientas depende del entorno y de
> la configuración de la máquina virtual.

---

## Descarga e instalación

### 1. Descargar SpecterOS

La máquina virtual de SpecterOS está disponible en formato `.ova`.

**[Descargar SpecterOS desde MEGA](https://mega.nz/folder/J4xkgbha#B84vNANc-gzMJ_cdFD_T0g)**

El repositorio contiene el código del launcher y su documentación, no la imagen OVA. No se publica actualmente en este README una suma de comprobación de la imagen.

### 2. Importar la máquina virtual

Importa el archivo `.ova` utilizando un hipervisor compatible.

Por ejemplo:

- VirtualBox
- VMware

Antes de iniciar la máquina, revisa los recursos asignados según las capacidades del equipo anfitrión.

### 3. Iniciar SpecterOS

Las credenciales iniciales son:

```text
Usuario:    specter
Contraseña: specter
```

> [!IMPORTANT]
> Inicia la máquina virtual inicialmente en un entorno aislado. Cambia la contraseña predeterminada antes de habilitar el acceso de red y revisa la configuración, los servicios y las actualizaciones de seguridad del sistema antes de utilizarlo.

---

## Casos de uso

SpecterOS puede utilizarse como:

- Laboratorio personal de OSINT
- Entorno de aprendizaje
- Máquina virtual para formación en ciberseguridad
- Plataforma centralizada de herramientas de investigación
- Entorno de recopilación y análisis de fuentes abiertas
- Base para experimentar con automatización de tareas OSINT
- Laboratorio para investigación de identidades y presencia digital
- Entorno para análisis de metadatos
- Plataforma para investigar dominios e infraestructura

---

## Tecnologías

<div align="center">

![Linux](https://img.shields.io/badge/Linux-334155?style=flat-square&logo=linux&logoColor=white)
![Ubuntu](https://img.shields.io/badge/Ubuntu-E95420?style=flat-square&logo=ubuntu&logoColor=white)
![Bash](https://img.shields.io/badge/Bash-38761D?style=flat-square&logo=gnubash&logoColor=white)
![OSINT](https://img.shields.io/badge/OSINT-334155?style=flat-square)

**Information Gathering · Cybersecurity · Metadata Analysis**

**Web Research · Network Reconnaissance**

</div>

---

## Arquitectura del proyecto

SpecterOS proporciona un entorno centralizado para acceder a
herramientas, recursos y aplicaciones utilizados durante
investigaciones OSINT.

### Arquitectura general

```mermaid
flowchart TD
    U["Usuario"]
    OS["SpecterOS · Ubuntu 22.04.5 LTS"]

    U --> OS

    OS --> B["Navegadores"]
    OS --> L["Launcher Bash"]
    OS --> A["Aplicaciones adicionales"]

    B --> F["Firefox"]
    B --> T["Tor Browser"]
    F --> R["Recursos y marcadores OSINT"]

    L --> C["Catálogo de 17 herramientas"]
    L --> D["Diagnóstico de dependencias"]
    L --> S["Controles de seguridad"]

    C --> G["Guías rápidas"]
    G --> TE["Sesión Bash interactiva"]
    TE --> M["Ejecución manual de herramientas"]

    A --> UT["Utilidades de apoyo"]

    R --> I["Investigación OSINT"]
    M --> I
    UT --> I

    classDef system fill:#9a3412,color:#ffffff,stroke:#9a3412
    classDef launcher fill:#166534,color:#ffffff,stroke:#166534
    classDef browser fill:#1e40af,color:#ffffff,stroke:#1e40af
    classDef auxiliary fill:#475569,color:#ffffff,stroke:#475569

    class OS system
    class L launcher
    class B browser
    class A auxiliary
```

### Flujo de ejecución del launcher

El launcher valida las entradas y configura el entorno antes
de permitir el acceso a las herramientas.

```mermaid
flowchart TD
    A["Inicio de SpecterOS"] --> B["Validación de argumentos"]

    B --> C{"Argumentos válidos"}
    C -->|No| ERR["Error de argumentos · Código 2"]
    C -->|Sí| D{"Modo de ejecución"}

    D -->|Ayuda o versión| INFO["Mostrar información"]
    INFO --> END0["Finalización · Código 0"]

    D -->|Menú o diagnóstico| P{"Usuario root"}
    P -->|Sí| END1["Ejecución rechazada · Código 1"]
    P -->|No| E["Configurar señales y PATH"]

    E --> V{"PATH válido"}
    V -->|No| END1
    V -->|Sí| MODE{"Modo seleccionado"}

    MODE -->|Diagnóstico CLI| CHECK["Comprobar dependencias"]
    CHECK --> RESULT["Resultado · Código 0 o 1"]

    MODE -->|Interactivo| MENU["Menú principal"]
    MENU --> OPT{"Opción seleccionada"}

    OPT -->|Salir o EOF| END0
    OPT -->|Diagnóstico| DEP["Comprobar dependencias"]
    DEP --> MENU

    OPT -->|No válida| WARN["Mostrar advertencia"]
    WARN --> MENU

    OPT -->|Herramienta| CAT["Resolver función registrada"]
    CAT --> AV{"Ejecutable disponible"}

    AV -->|No| MISS["Advertencia de dependencia"]
    AV -->|Sí| GUIDE["Preparar guía rápida"]
    MISS --> GUIDE

    GUIDE --> TERM["Preparar argumentos de terminal"]
    TERM --> SESSION["Abrir sesión Bash"]
    SESSION --> MENU

    classDef start fill:#334155,color:#ffffff,stroke:#334155
    classDef success fill:#166534,color:#ffffff,stroke:#166534
    classDef error fill:#991b1b,color:#ffffff,stroke:#991b1b
    classDef warning fill:#92400e,color:#ffffff,stroke:#92400e
    classDef interactive fill:#1e40af,color:#ffffff,stroke:#1e40af

    class A start
    class END0 success
    class ERR,END1 error
    class WARN,MISS warning
    class MENU,SESSION interactive
```

### Responsabilidades del launcher

| Componente | Responsabilidad |
|---|---|
| `main()` | Punto de entrada y selección del modo de ejecución. |
| `check_privileges()` | Aplicación del principio de mínimo privilegio. |
| `configure_signals()` | Registro de manejadores de señales. |
| `configure_path()` | Normalización del entorno de ejecución. |
| `check_dependencies()` | Diagnóstico de disponibilidad de herramientas. |
| `dispatch_tool()` | Validación y resolución de funciones registradas. |
| `show_tool_guide()` | Preparación del contenido de las guías. |
| `quote_terminal_args()` | Serialización de argumentos para Tilix. |
| `run_terminal()` | Apertura controlada de sesiones de terminal. |
| `menu()` | Interacción con el usuario. |

Esta separación de responsabilidades facilita el mantenimiento
del launcher y reduce la duplicación de código.

Las herramientas no se ejecutan automáticamente. El usuario
introduce manualmente los comandos desde la sesión interactiva.

---

## Estructura del repositorio

```text
SpecterOS/
├── .gitattributes
├── .gitignore
├── LICENSE
├── README.md
├── README.en.md
├── SECURITY.md
├── specter.sh
└── images/
    ├── escritorio.png
    ├── launcher.png
    ├── ejemploHerramienta.png
    └── firefox.png
```

### `specter.sh`

Launcher principal desarrollado en **Bash**.

Centraliza las guías de las herramientas y abre sesiones interactivas de Bash para su ejecución manual.

### `images/`

Contiene las capturas utilizadas para documentar visualmente el funcionamiento del proyecto.

---

## Filosofía del proyecto

SpecterOS nace con una idea sencilla:

> **Reducir el tiempo dedicado a preparar el entorno para poder dedicarlo a investigar.**

En lugar de instalar, localizar y organizar herramientas cada vez que se crea un laboratorio, SpecterOS proporciona una base previamente preparada.

El proyecto también busca facilitar el aprendizaje mediante un launcher que combina:

```text
Herramienta
    +
Explicación
    +
Ejemplo
    +
Contexto
```

---

## Seguridad del launcher

SpecterOS incorpora diferentes medidas de programación defensiva
orientadas a reducir los riesgos asociados a la ejecución de procesos
y al tratamiento de entradas en Bash.

### Comunicación de vulnerabilidades

Si identificas una vulnerabilidad relacionada con SpecterOS,
consulta la [política de seguridad](SECURITY.md) del proyecto
para conocer el procedimiento de comunicación responsable.

### Validación de entradas

- Validación de argumentos mediante una lista de opciones permitidas.
- Validación de las opciones introducidas en el menú.
- Ejecución exclusiva de funciones registradas en el catálogo.
- Rechazo de argumentos desconocidos.
- Ausencia de evaluación dinámica mediante `eval`.

### Ejecución segura de procesos

- Separación entre instrucciones ejecutables y datos.
- Utilización de arrays de argumentos.
- Utilización de instrucciones Bash constantes.
- Serialización de argumentos para Tilix.
- Tratamiento literal del contenido de las guías.
- Gestión controlada de errores durante la apertura de terminales.

### Seguridad del entorno

- Eliminación de entradas vacías y relativas del PATH.
- Eliminación de rutas duplicadas.
- Conservación de la prioridad de las rutas existentes.
- Incorporación controlada de `$HOME/.local/bin`.
- Eliminación de `BASH_ENV` y `ENV` al iniciar nuevos procesos Bash
  desde el launcher.
- Comprobación de la ruta del intérprete Bash.

### Principio de mínimo privilegio

SpecterOS no necesita privilegios de root para su funcionamiento.

El launcher bloquea la ejecución del menú interactivo y del
diagnóstico de dependencias cuando detecta un EUID igual a cero.

Las opciones de ayuda y versión permanecen disponibles.

### Gestión de señales

El launcher incorpora tratamiento explícito de las señales:

- `SIGINT`
- `SIGTERM`
- `SIGHUP`

Esto permite finalizar el proceso principal de manera controlada
y proporcionar códigos de salida documentados.

### Principios de diseño

Los controles implementados se basan en:

- Secure Coding.
- Defense in Depth.
- Principle of Least Privilege.
- Input Validation.
- Separation of Concerns.
- Programación defensiva.

### Alcance y limitaciones

> [!IMPORTANT]
> SpecterOS no constituye un sandbox ni un mecanismo de aislamiento
> de procesos. Sus controles reducen determinados riesgos, pero no
> garantizan la seguridad del sistema anfitrión ni de las herramientas
> de terceros.

La normalización del PATH no garantiza la integridad de los
ejecutables existentes. Las sesiones interactivas conservan los
archivos de inicialización habituales del usuario.

El control de privilegios mediante EUID está orientado a sistemas
Linux y no garantiza la detección de privilegios administrativos
en Windows.

La finalización del launcher tampoco garantiza el cierre de todas
las terminales gráficas iniciadas de forma independiente.

---

## Uso responsable

> [!WARNING]
> SpecterOS ha sido desarrollado con fines educativos, de investigación y aprendizaje.

Las herramientas incluidas o referenciadas en el proyecto deben utilizarse únicamente:

- Sobre sistemas propios
- Sobre información públicamente accesible cuyo tratamiento esté permitido por la legislación y las condiciones aplicables
- En entornos de laboratorio
- En sistemas para los que se disponga de autorización expresa

Algunas herramientas pueden realizar técnicas de reconocimiento activo. Que un sistema sea accesible desde Internet no implica que exista autorización para escanearlo. Utiliza sistemas propios o laboratorios expresamente autorizados para esas operaciones.

El usuario es responsable de:

- Cumplir la legislación aplicable
- Respetar la privacidad de terceros
- Respetar las condiciones de servicio de las plataformas consultadas
- Obtener autorización antes de interactuar con sistemas de terceros
- Utilizar las herramientas de forma ética y responsable

**SpecterOS no está diseñado para facilitar accesos no autorizados ni actividades ilícitas.**

---

## Herramientas de terceros

SpecterOS integra o facilita el acceso a diferentes proyectos desarrollados por terceros.

Cada herramienta mantiene:

- Su propia licencia
- Sus propios autores
- Sus propios términos de uso
- Su propia documentación

SpecterOS actúa como un entorno de **organización, integración y acceso** a estas herramientas.

Los derechos sobre cada proyecto pertenecen a sus respectivos autores.

---

## Licencia

El código fuente original de SpecterOS se distribuye bajo la
licencia MIT.

Consulta el archivo [LICENSE](LICENSE) para obtener más información.

Las herramientas, aplicaciones, recursos y componentes de terceros
mantienen sus respectivas licencias y condiciones de distribución.

La licencia MIT del repositorio no sustituye ni modifica las licencias
de los componentes incluidos en la máquina virtual.

---

## Autor

<div align="center">

### Rubén Teijeiro

**Java Full Stack Developer | Application Security | Secure Coding**

[![GitHub](https://img.shields.io/badge/GitHub-lubineitor-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/lubineitor)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Rub%C3%A9n%20Teijeiro-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/rubenteijeiro/)

</div>

---

## Sobre SpecterOS

**SpecterOS** es un proyecto personal orientado al aprendizaje
y la investigación práctica de Open Source Intelligence.

Si el proyecto te resulta útil, puedes contribuir mediante
propuestas, mejoras o documentación.

---

<div align="center">

**OSINT · LINUX · BASH · CYBERSECURITY**

[Volver arriba](#specteros)

</div>
