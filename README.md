<div align="center">
    <img src="public/images/raven.svg" width="200px" />
</div>

# RAVEN C2 Framework

RAVEN is a Java-based, multi-platform adversary-emulation and command-and-control framework for authorized security testing. It provides TCP, TLS, mutual-TLS, HTTP, and HTTPS listeners, several operator interfaces, agent generation, session management, and a collaborative TeamServer mode.

> RAVEN is under active development. Use a version-controlled lab environment and test changes before operational use.

<details>
<summary>LEGAL DISCLAIMER</summary>

> **RAVEN C2 Framework is an offensive security tool designed exclusively for:**
>
> - Authorized penetration testing and red team engagements
> - Controlled lab and research environments
> - Cybersecurity education under supervised conditions
>
> **You MUST have explicit written authorization from the system/network owner before deployment.**
> Unauthorized use constitutes a criminal offense under applicable international and local cybercrime laws, including but not limited to:
>
> | Jurisdiction      | Applicable Law                                                |
> | ----------------- | ------------------------------------------------------------- |
> | 🇺🇸 United States  | Computer Fraud and Abuse Act (CFAA) — 18 U.S.C. § 1030        |
> | 🇬🇧 United Kingdom | Computer Misuse Act 1990 (CMA)                                |
> | 🇪🇺 European Union | Directive on Attacks Against Information Systems (2013/40/EU) |
> | 🇦🇺 Australia      | Criminal Code Act 1995 — Part 10.7                            |
> | 🇮🇩 Indonesia      | UU ITE No. 19 Tahun 2016 — Pasal 30-32                        |
> | 🌐 International  | Budapest Convention on Cybercrime (ETS No. 185)               |
>
> **The author ([MatrixTM26](https://github.com/MatrixTM26)) provides this tool for legitimate security research and assumes NO liability for:**
>
> - Unauthorized access or intrusion conducted with this framework
> - Data loss, damage, or exposure resulting from misuse
> - Legal consequences arising from unlawful deployment
> - Any direct or indirect harm caused by third-party usage
>
> By downloading, cloning, building, or executing RAVEN in any form, you acknowledge that:
>
> 1. You are a qualified security professional acting within legal and ethical boundaries
> 2. You hold valid written authorization for all target systems
> 3. You accept full legal and moral responsibility for your actions
> 4. Misuse of this tool is a violation of this license and applicable law
>
> **If you are unsure whether your use case is authorized — it is not. Stop and consult a legal professional.**

</details>

---

## Features

- **Interfaces:** standalone CLI, JavaFX GUI, standalone or integrated Web Panel, and TeamServer CLI/GUI/Web clients
- **Listeners:** multi-protocol, raw TCP, HTTP, HTTPS, TLS, mutual TLS, and full mTLS
- **Agent generation:** Java agent source plus PKCS12 agent and CA certificates
- **Supported agent languages:** Java source generation from the server; the included standalone implant is Java
- **Session operations:** listing, targeting, command execution, broadcasts, task history, and session export
- **Recon and filesystem:** system discovery, screenshots, clipboard, keylogging, browser credentials, file search, and file transfer
- **Lateral operations:** pivots, port forwarding, SOCKS5, spawning, shellcode injection, and persistence
- **Operator controls:** SUPER, ADMIN, OPERATOR, and MEMBER roles; profiles, chat, kick, and account management
- **Storage:** in-memory, SQLite, PostgreSQL, and MongoDB backends
- **Transport security:** TLSv1.3 configuration and mTLS certificate validation where enabled
- **Cross-platform:** Windows, Linux, and macOS support through the JVM

---

## Requirements

- **Java 21+** (Temurin or equivalent JDK; JavaFX GUI requires platform JavaFX components)
- **Maven 3.8+**
- **Git**

---

## Installation

### 1. Clone the Repository

```bash
git clone --branch main https://github.com/MatrixTM26/RAVEN-C2.git
cd RAVEN-C2
```

<details>
<summary>Other branches</summary>

> CONTRIB branch — for contributions, pull requests, and development

```bash
git clone --branch contrib https://github.com/MatrixTM26/RAVEN-C2.git
cd RAVEN-C2
```

> **MASTER | SEC | DEV** — Reserved for owner/admin commits and upcoming version development only.

</details>

### 2. Build the Project

```bash
cd RAVEN/RAVEN-SERVER
mvn clean package -q
```

The Maven assembly is written to `RAVEN/RAVEN-SERVER/target/raven-3.0.0.jar`.
The repository also contains a prebuilt copy at `RAVEN/raven.jar`.

---

## Configuration

Server and operator settings are defined in `RAVEN/RAVEN-SERVER/config/`. Review the supplied defaults and documentation before using the software in an authorized environment.

---

## Interface Modes

- **CLI Mode** — terminal interface for local operators.
- **Web Panel** — authenticated browser interface.
- **JavaFX GUI** — desktop interface with overview, listeners, sessions, command center, terminal, logs, and settings.
- **TeamServer** — backend agent/API mode or a connected CLI/GUI/Web client. The backend API uses port `5001` by default.

---

## Security Features

- **AES-256-GCM** encryption for all agent communication
- **Mutual TLS (mTLS)** with PKCS12 keystores for agent authentication
- **Full certificate lifecycle** management — CA → Server → Agent
- **Role-based access control** with four operator permission levels
- **TLSv1.3** enforced for all encrypted transport

---

## Database Backends

RAVEN supports multiple storage backends, configured in `raven.properties` via `db.type`:

| Backend    | Value      | Notes                          |
| ---------- | ---------- | ------------------------------ |
| In-memory  | `none`     | Default, no persistence        |
| SQLite     | `sqlite`   | File-based, no server required |
| PostgreSQL | `postgres` | Production-grade relational DB |
| MongoDB    | `mongo`    | Document-oriented store        |

---

## Operator Roles

| Role       | Description            | Permissions                      |
| ---------- | ---------------------- | -------------------------------- |
| `SUPER`    | Top operator hierarchy | read, write, exec, kick `[rwxk]` |
| `ADMIN`    | 2nd operator hierarchy | read, write, exec `[rwx-]`       |
| `OPERATOR` | 3rd operator hierarchy | read, exec `[r-x-]`              |
| `MEMBER`   | 4th operator hierarchy | read `[r---]`                    |

---

## Documentation

- **Quick Start Guide:** [QUICKSTART.md](./QUICKSTART.md)
- **Documentation:** [Open](https://matrixtm26.github.io/RAVEN-C2/)
- **Wiki:** [Open](https://github.com/MatrixTM26/RAVEN-C2/wiki)
- **Security Policy:** [SECURITY.md](./SECURITY.md)
- **Contributing:** [CONTRIBUTING.md](./CONTRIBUTING.md)
- **Code of Conduct:** [CODE-OF-CONDUCT.md](./CODE-OF-CONDUCT.md)
- **Support:** [SUPPORT.md](./SUPPORT.md)

---

<p align="center">
    &copy;
    Copyright 2023-2026
    <a href="https://github.com/MatrixTM26">@MatrixTM26</a>
    &nbsp;
    &middot;
    &nbsp;
    All right reserved.
    <br>
    Licensed under
    &nbsp;
    <a href="./LICENSE">AGPL-V3</a>
</p>

## Contact

[COSTACT](mailto:anonymous.matrixtm26.dev@gmail.com)
