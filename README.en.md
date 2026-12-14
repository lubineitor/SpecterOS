<div align="center">

# SpecterOS

**OSINT · Linux · Bash · Cybersecurity**

A virtualized environment for OSINT research and learning.

![Ubuntu](https://img.shields.io/badge/Ubuntu-22.04%20LTS-E95420?style=for-the-badge&logo=ubuntu&logoColor=white)
![Bash](https://img.shields.io/badge/Bash-Shell-38761D?style=for-the-badge&logo=gnubash&logoColor=white)
![OSINT](https://img.shields.io/badge/OSINT-Research-334155?style=for-the-badge)
[![License](https://img.shields.io/badge/License-MIT-475569?style=for-the-badge)](LICENSE)
[![Security](https://img.shields.io/badge/Security-Policy-1D4ED8?style=for-the-badge)](SECURITY.md)

[Español](README.md) · **English**

[Download](#download-and-installation) ·
[Launcher](#specteros-launcher) ·
[Tools](#included-tools) ·
[Architecture](#project-architecture) ·
[Security](#launcher-security)

</div>

**SpecterOS** is a virtualized environment based on **Ubuntu 22.04.5 LTS**, designed to centralize tools, resources and utilities used in **Open Source Intelligence (OSINT)** investigations.

The project combines a preconfigured Linux environment with OSINT tools, specialized web resources and an **interactive Bash launcher** that displays quick reference guides and opens terminal sessions for manual tool usage.

Its goal is to reduce the time spent preparing the environment so that users can focus on research, analysis and learning.

---

## Overview

![SpecterOS desktop](images/escritorio.png)

---

## Contents

<details>
<summary><strong>View full table of contents</strong></summary>

- [Objective](#objective)
- [Features](#features)
- [SpecterOS Launcher](#specteros-launcher)
- [Included tools](#included-tools)
- [Web resources](#web-resources)
- [Browsers](#browsers)
- [Additional applications](#additional-applications)
- [Using the launcher](#using-the-launcher)
- [Dependency diagnostics](#dependency-diagnostics)
- [Download and installation](#download-and-installation)
- [Use cases](#use-cases)
- [Technologies](#technologies)
- [Project architecture](#project-architecture)
- [Repository structure](#repository-structure)
- [Project philosophy](#project-philosophy)
- [Launcher security](#launcher-security)
- [Responsible use](#responsible-use)
- [Third-party tools](#third-party-tools)
- [License](#license)
- [Author](#author)
- [About SpecterOS](#about-specteros)

</details>

---

## Objective

OSINT investigations often involve multiple tools, search engines, web services and utilities from different sources.

**SpecterOS aims to reduce this fragmentation by providing a centralized, research-ready environment.**

The project primarily focuses on tasks related to:

- Domain and subdomain research
- Public information gathering
- IP address research
- Infrastructure analysis
- Username research
- Email address research
- Metadata analysis
- Website crawling
- Social media research
- Multimedia file analysis
- OSINT task automation

SpecterOS is primarily intended as a **learning, laboratory and research environment**.

---

## Features

- Based on **Ubuntu 22.04.5 LTS**
- Distributed as an `.ova` virtual machine
- Environment prepared for OSINT investigations
- CLI tools organized by category
- Specialized web resources and bookmarks
- Firefox and Tor Browser
- Tools for domains, usernames, email addresses, metadata and infrastructure
- Interactive launcher written in **Bash**
- Integrated quick reference guides
- Examples and common options available from the launcher
- Environment prepared for learning and laboratory work
- Availability diagnostics for all 17 tools
- Individual dependency checks
- Access to guides even when tools are not installed
- Automatic inclusion of `$HOME/.local/bin` when available
- Intended compatibility with X11 and Wayland graphical sessions
- Terminal management through Tilix, GNOME Terminal and the current terminal
- Input validation and recovery from selection errors
- CLI with strict argument validation
- Separation of data and executable instructions
- PATH normalization and removal of relative paths
- Protection of the startup environment of child Bash processes
- Restriction on running as root
- Controlled handling of system signals
- Documented exit codes for automation

---

## SpecterOS Launcher

One of the main components of the project is the **interactive SpecterOS launcher**, written in **Bash**.

The launcher centralizes access to the main tools available in the environment and organizes them by purpose.

![SpecterOS launcher](images/launcher.png)

It currently provides **17 tool entries**, organized into five categories:

### Tool catalog

| Category | Tools |
|---|:---:|
| Email, domains and subdomains | 6 |
| Usernames and profiles | 4 |
| Web research and automation | 3 |
| Documents and metadata | 3 |
| Infrastructure and IP addresses | 1 |
| **Total** | **17** |

[View the tool catalog](#included-tools)

When a tool is selected, the launcher checks whether its executable can be located in the PATH, displays a warning if it cannot be found, provides a quick reference guide and opens an interactive Bash session when a suitable terminal is available. The examples are not executed automatically.

For each utility, it provides information such as:

- Purpose of the tool
- Basic examples
- Common options
- Recommended usage context

SpecterOS can therefore be used both as a **research environment** and as a **hands-on OSINT learning tool**.

---

## Included tools

The launcher includes guides for **17 main tools**. Actual availability and command-line options depend on the installation and the version included in the virtual machine.

### Domains, subdomains and infrastructure

| Tool | Purpose |
|---|---|
| **theHarvester** | Gathering email addresses, hosts, IP addresses and subdomains from public sources |
| **Sublist3r** | Subdomain enumeration using multiple sources |
| **Amass** | Asset discovery, subdomain discovery and external attack surface analysis |
| **Nmap** | Analysis of network hosts, ports and services |
| **DNSRecon** | Enumeration and analysis of DNS information |
| **Dmitry** | Gathering public information about domains and IP addresses |

### Usernames and profiles

| Tool | Purpose |
|---|---|
| **Sherlock** | Username searches across multiple platforms |
| **Maigret** | Username research and report generation |
| **Holehe** | Checking whether email addresses are associated with different services |
| **Instaloader** | Gathering publicly available information on Instagram |

### Web research and automation

| Tool | Purpose |
|---|---|
| **WebScrape** | Extracting content and data available on websites |
| **Photon** | Crawling and collecting URLs, endpoints and files |
| **SpiderFoot** | Automating OSINT information gathering and correlation |

### Documents and metadata

| Tool | Purpose |
|---|---|
| **Metagoofil** | Locating public documents and analyzing their metadata |
| **ExifTool** | Reading and analyzing metadata from multiple file formats |
| **MediaInfo** | Obtaining technical information and metadata from multimedia files |

### Infrastructure and IP addresses

| Tool | Purpose |
|---|---|
| **Metabigor** | Researching information related to IP addresses, ASNs, domains and infrastructure |

### Usage example

![Example of a tool running in SpecterOS](images/ejemploHerramienta.png)

> Use fictional data, systems you own or authorized environments when reproducing the examples.

---

## Web resources

In addition to the installed tools, SpecterOS includes an organized collection of web resources used in OSINT investigations.

The resources are grouped into categories.

### Resources organized in Firefox

![OSINT resources in Firefox](images/firefox.png)

<details>
<summary><strong>View all OSINT resources</strong></summary>

### Email

Examples include:

- Email Header Analyzer
- Have I Been Pwned
- Hunter
- LeakCheck
- Verify Email Addresses
- VoilaNorbert

### Domains and websites

Examples include:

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

### Geolocation

Resources related to:

- Geolocation
- Solar analysis
- Flight tracking
- IP address information

### IP addresses

Resources for consulting information related to:

- Reputation
- ASN
- Infrastructure
- DNS
- Public network information

### Multimedia

Web tools focused on:

- Reverse image search
- Image forensic analysis
- File comparison
- Metadata extraction

### Social media and usernames

Resources focused on:

- Username research
- Identification of public profiles
- Digital footprint analysis
- Social media research

### Phone numbers

Resources for consulting public information related to:

- Telephone numbering
- Carriers
- Directories
- Information associated with phone numbers

</details>

---

## Browsers

SpecterOS includes two main browsers.

### Mozilla Firefox

Configured with resources and bookmarks related to OSINT research.

### Tor Browser

Available as an alternative for certain browsing and research scenarios.

---

## Additional applications

In addition to tools specifically related to OSINT, the environment includes several supporting utilities.

These include:

- Google Earth
- KeePassX
- LibreOffice
- VLC
- Shotwell
- Tilix
- File management and analysis utilities

---

## Using the launcher

The source code of the launcher is available in this repository:

```text
specter.sh
```

To run the script on Linux with Bash, open a terminal and navigate to the repository directory. Administrator privileges are not required to start the menu:

```bash
chmod +x specter.sh
./specter.sh
```

The script does not install tools or their dependencies. Within the SpecterOS environment, it is designed to work with preinstalled tools. Outside the virtual machine, you must have the utilities you intend to use.

The launcher uses Tilix when a compatible graphical session is available. If it is unavailable, the launcher attempts to use GNOME Terminal. Without a graphical environment or these terminal emulators, it uses the current interactive terminal.

At startup, a menu similar to the following is displayed (translated here for reference; the launcher interface is currently in Spanish):

<details>
<summary><strong>View the full SpecterOS menu</strong></summary>

```text
========================= SpecterOS =========================

» Email / Domains / Subdomains

  [1]  theHarvester
  [2]  Sublist3r
  [3]  Amass
  [4]  Nmap
  [5]  DNSRecon
  [6]  Dmitry

» Usernames / Profiles

  [7]  Sherlock
  [8]  Maigret
  [9]  Holehe
  [10] Instaloader

» Web Research / Crawling / Automation

  [11] WebScrape
  [12] Photon
  [13] SpiderFoot

» Documents / Metadata / Multimedia

  [14] Metagoofil
  [15] ExifTool
  [16] MediaInfo

» Infrastructure / IP

  [17] Metabigor

» System / Diagnostics

  [18] Check dependencies

  [0] Exit
```

</details>

When a tool is selected, the launcher displays basic information related to:

```text
Purpose
    │
    ├── Examples
    ├── Common options
    └── Usage context
```

After displaying the guide, the launcher opens Bash so you can enter your own commands. Examples are displayed as text and are not executed automatically. Some operations may require explicit authorization or additional permissions.

### Command-line interface

SpecterOS provides several execution modes:

```bash
./specter.sh
./specter.sh --check
./specter.sh --help
./specter.sh --version
```

| Argument | Description |
|---|---|
| No arguments | Starts the interactive menu. |
| `--check` | Checks dependencies. |
| `-h`, `--help` | Displays help. |
| `-v`, `--version` | Displays the launcher version. |

Unknown arguments and combinations of multiple arguments are explicitly rejected.

### Exit codes

| Code | Meaning |
|---|---|
| `0` | Successful execution. |
| `1` | Missing dependencies or execution error. |
| `2` | Invalid arguments. |
| `129` | Termination via SIGHUP. |
| `130` | Interruption via SIGINT. |
| `143` | Termination via SIGTERM. |

---

## Dependency diagnostics

SpecterOS includes a diagnostic system that checks the availability of the executables associated with the launcher's 17 tools without running them or making external network connections.

### Diagnostics from the command line

```bash
./specter.sh --check
```

It can also be run through Bash:

```bash
bash specter.sh --check
```

The diagnostics provide information about:

- Launcher version.
- Bash version.
- Operating system.
- Executables available in the PATH.
- Executables that could not be located.
- Summary of dependency status.

### Diagnostics from the interactive menu

Select the following option (displayed as `Comprobar dependencias` in the launcher):

```text
[18] Check dependencies
```

The launcher displays the status of the tools and allows you to return to the main menu.

### Diagnostic exit codes

| Code | Meaning |
|---|---|
| `0` | All required executables are available. |
| `1` | One or more executables cannot be found in the PATH. |

### Individual dependency checks

When a tool is selected, SpecterOS checks whether its executable is available.

If it cannot be found, the launcher displays a warning but still allows access to its guide and an interactive Bash session when a suitable terminal is available.

### PATH configuration

The launcher checks whether `$HOME/.local/bin` exists and adds it to the process PATH when necessary.

This configuration:

- Preserves existing absolute paths.
- Avoids duplicate entries.
- Does not permanently modify system configuration.
- Does not install tools automatically.

> [!NOTE]
> The diagnostics check executable availability but do not verify versions, integrity or functionality. Tool availability depends on the environment and virtual machine configuration.

---

## Download and installation

### 1. Download SpecterOS

The SpecterOS virtual machine is available in `.ova` format.

**[Download SpecterOS from MEGA](https://mega.nz/folder/J4xkgbha#B84vNANc-gzMJ_cdFD_T0g)**

The repository contains the launcher source code and documentation, not the OVA image. A checksum for the image is not currently published in this README.

### 2. Import the virtual machine

Import the `.ova` file using a compatible hypervisor.

For example:

- VirtualBox
- VMware

Before starting the virtual machine, review its resource allocation according to the host computer's capabilities.

### 3. Start SpecterOS

The initial credentials are:

```text
Username: specter
Password: specter
```

> [!IMPORTANT]
> Initially start the virtual machine in an isolated environment. Change the default password before enabling network access, and review the system configuration, services and security updates before using it.

---

## Use cases

SpecterOS can be used as:

- A personal OSINT laboratory
- A learning environment
- A virtual machine for cybersecurity training
- A centralized platform for research tools
- An environment for open-source information gathering and analysis
- A foundation for experimenting with OSINT task automation
- A laboratory for digital identity and footprint research
- An environment for metadata analysis
- A platform for domain and infrastructure research

---

## Technologies

<div align="center">

![Linux](https://img.shields.io/badge/Linux-334155?style=flat-square&logo=linux&logoColor=white)
![Ubuntu](https://img.shields.io/badge/Ubuntu-E95420?style=flat-square&logo=ubuntu&logoColor=white)
![Bash](https://img.shields.io/badge/Bash-38761D?style=flat-square&logo=gnubash&logoColor=white)
![OSINT](https://img.shields.io/badge/OSINT-334155?style=flat-square)

**Information Gathering · Cybersecurity · Metadata Analysis**

**Web Research · Network Reconnaissance**

</div>

---

## Project architecture

SpecterOS provides a centralized environment for accessing
tools, resources and applications used during OSINT investigations.

### General architecture

```mermaid
flowchart TD
    U["User"]
    OS["SpecterOS · Ubuntu 22.04.5 LTS"]

    U --> OS

    OS --> B["Web browsers"]
    OS --> L["Bash launcher"]
    OS --> A["Additional applications"]

    B --> F["Firefox"]
    B --> T["Tor Browser"]
    F --> R["OSINT resources and bookmarks"]

    L --> C["Catalog of 17 tools"]
    L --> D["Dependency diagnostics"]
    L --> S["Security controls"]

    C --> G["Quick guides"]
    G --> TE["Interactive Bash session"]
    TE --> M["Manual tool execution"]

    A --> UT["Supporting utilities"]

    R --> I["OSINT investigation"]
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

### Launcher execution flow

The launcher validates inputs and configures the execution
environment before providing access to the tools.

```mermaid
flowchart TD
    A["Start SpecterOS"] --> B["Argument validation"]

    B --> C{"Valid arguments"}
    C -->|No| ERR["Argument error · Exit code 2"]
    C -->|Yes| D{"Execution mode"}

    D -->|Help or version| INFO["Display information"]
    INFO --> END0["Exit · Code 0"]

    D -->|Menu or diagnostics| P{"Root user"}
    P -->|Yes| END1["Execution rejected · Code 1"]
    P -->|No| E["Configure signals and PATH"]

    E --> V{"Valid PATH"}
    V -->|No| END1
    V -->|Yes| MODE{"Selected mode"}

    MODE -->|CLI diagnostics| CHECK["Check dependencies"]
    CHECK --> RESULT["Result · Exit code 0 or 1"]

    MODE -->|Interactive| MENU["Main menu"]
    MENU --> OPT{"Selected option"}

    OPT -->|Exit or EOF| END0
    OPT -->|Diagnostics| DEP["Check dependencies"]
    DEP --> MENU

    OPT -->|Invalid| WARN["Display warning"]
    WARN --> MENU

    OPT -->|Tool| CAT["Resolve registered function"]
    CAT --> AV{"Executable available"}

    AV -->|No| MISS["Dependency warning"]
    AV -->|Yes| GUIDE["Prepare quick guide"]
    MISS --> GUIDE

    GUIDE --> TERM["Prepare terminal arguments"]
    TERM --> SESSION["Open Bash session"]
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

### Launcher responsibilities

| Component | Responsibility |
|---|---|
| `main()` | Entry point and execution mode selection. |
| `check_privileges()` | Enforcement of the principle of least privilege. |
| `configure_signals()` | Registration of signal handlers. |
| `configure_path()` | Execution environment normalization. |
| `check_dependencies()` | Tool availability diagnostics. |
| `dispatch_tool()` | Validation and resolution of registered functions. |
| `show_tool_guide()` | Preparation of tool guide content. |
| `quote_terminal_args()` | Argument serialization for Tilix. |
| `run_terminal()` | Controlled opening of terminal sessions. |
| `menu()` | User interaction. |

This separation of responsibilities improves maintainability
and reduces code duplication.

Tools are not executed automatically. Users manually enter
commands within the interactive terminal session.

---

## Repository structure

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

Main launcher written in **Bash**.

It centralizes tool guides and opens interactive Bash sessions for manual execution.

### `images/`

Contains the screenshots used to document how the project works.

---

## Project philosophy

SpecterOS is built around a simple idea:

> **Reduce the time spent preparing the environment so that more time can be devoted to research.**

Instead of installing, locating and organizing tools every time a laboratory is created, SpecterOS provides a preconfigured foundation.

The project also aims to facilitate learning through a launcher that combines:

```text
Tool
  +
Explanation
  +
Example
  +
Context
```

---

## Launcher security

SpecterOS incorporates defensive programming measures designed to reduce risks associated with process execution and input handling in Bash.

### Vulnerability reporting

If you identify a vulnerability related to SpecterOS, consult the project's [security policy](SECURITY.md) for the responsible reporting procedure.

### Input validation

- Argument validation using an allowlist.
- Validation of options entered in the menu.
- Execution limited to functions registered in the catalog.
- Rejection of unknown arguments.
- No dynamic evaluation through `eval`.

### Secure process execution

- Separation of executable instructions and data.
- Use of argument arrays.
- Use of constant Bash instructions.
- Argument serialization for Tilix.
- Literal treatment of guide content.
- Controlled error handling when opening terminals.

### Environment security

- Removal of empty and relative PATH entries.
- Removal of duplicate paths.
- Preservation of the priority of existing valid paths.
- Controlled inclusion of `$HOME/.local/bin`.
- Removal of `BASH_ENV` and `ENV` when starting new Bash processes from the launcher.
- Validation of the Bash interpreter path.

### Principle of least privilege

SpecterOS does not require root privileges to operate.

The launcher blocks the interactive menu and dependency diagnostics when it detects an effective user ID (EUID) of zero.

Help and version options remain available.

### Signal handling

The launcher explicitly handles the following signals:

- `SIGINT`
- `SIGTERM`
- `SIGHUP`

This allows the main process to terminate in a controlled manner and return documented exit codes.

### Design principles

The implemented controls are based on:

- Secure Coding.
- Defense in Depth.
- Principle of Least Privilege.
- Input Validation.
- Separation of Concerns.
- Defensive programming.

### Scope and limitations

> [!IMPORTANT]
> SpecterOS is not a sandbox or process isolation mechanism. Its controls reduce certain risks but do not guarantee the security of the host system or third-party tools.

PATH normalization does not guarantee the integrity of existing executables. Interactive sessions retain the user's usual startup files.

Privilege checks based on EUID are intended for Linux systems and do not guarantee detection of administrative privileges on Windows.

Terminating the launcher also does not guarantee that independently started graphical terminals will be closed.

---

## Responsible use

> [!WARNING]
> SpecterOS was developed for educational, research and learning purposes.

The tools included or referenced in the project must only be used:

- On systems you own
- On publicly accessible information whose processing is permitted by applicable laws and conditions
- In laboratory environments
- On systems for which explicit authorization has been granted

Some tools can perform active reconnaissance. A system being accessible from the Internet does not imply authorization to scan it. Use systems you own or explicitly authorized laboratories for these operations.

Users are responsible for:

- Complying with applicable laws
- Respecting the privacy of others
- Respecting the terms of service of the platforms consulted
- Obtaining authorization before interacting with third-party systems
- Using the tools ethically and responsibly

**SpecterOS is not designed to facilitate unauthorized access or unlawful activities.**

---

## Third-party tools

SpecterOS integrates or facilitates access to various projects developed by third parties.

Each tool retains:

- Its own license
- Its own authors
- Its own terms of use
- Its own documentation

SpecterOS acts as an environment for **organizing, integrating and accessing** these tools.

The rights to each project belong to its respective authors.

---

## License

The original SpecterOS source code is distributed under the MIT license.

See the [LICENSE](LICENSE) file for more information.

Third-party tools, applications, resources and components retain their respective licenses and distribution terms.

The MIT license of this repository does not replace or modify the licenses of components included in the virtual machine.

---

## Author

<div align="center">

### Rubén Teijeiro

**Java Full Stack Developer | Application Security | Secure Coding**

[![GitHub](https://img.shields.io/badge/GitHub-lubineitor-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/lubineitor)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Rub%C3%A9n%20Teijeiro-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/rubenteijeiro/)

</div>

---

## About SpecterOS

**SpecterOS** is a personal project focused on learning
and hands-on research in Open Source Intelligence.

If you find the project useful, you can contribute through
suggestions, improvements or documentation.

---

<div align="center">

**OSINT · LINUX · BASH · CYBERSECURITY**

[Back to top](#specteros)

</div>
