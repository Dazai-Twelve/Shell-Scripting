# 🐚 Shell-Scripting — Security & Lab Automation Toolkit

![Bash](https://img.shields.io/badge/Bash-4EAA25?style=for-the-badge&logo=gnubash&logoColor=white)
![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Kali Linux](https://img.shields.io/badge/Kali_Linux-557C94?style=for-the-badge&logo=kalilinux&logoColor=white)

Menu-driven Bash wrapper and Python brute-force/enumeration scripts built for authorized **DVWA / VulnWeb** web security labs.

---

## 🔀 Interactive Menu Routing (`main.sh`)

```mermaid
flowchart TD
    START["main.sh (Menu)"] --> C1["1. SQL Injection -> sqlmap.sh"]
    START --> C2["2. XSS / Exploits -> metasploit.sh"]
    START --> C3["3. Directory / CSRF Enumeration -> gobuster.sh"]
    START --> C4["4. Brute Force -> hydramain.sh / Python Scripts"]
    START --> C5["5. Exit"]
```

---

## 📂 Script Inventory

| Script | Language | Purpose |
| :--- | :--- | :--- |
| `main.sh` | Bash | Terminal menu launcher (`tput` styling) dispatching scanner modules |
| `DWVA.sh` | Bash | Bilingual (EN/ES) automated DVWA installer (`apt` + MySQL setup checks) |
| `gobuster.sh`, `sqlmap.sh`, `hydra.sh`, `hydra2.sh` | Bash | Wrappers for Gobuster, SQLMap, and Hydra lab runs |
| `hydra_bruteforce.py`, `dvwa_bruteforce.py`, `vulnweb_bruteforce.py`, `web_bruteforce.py`, `brute_force.py` | Python | `requests.Session()` + `BeautifulSoup` CSRF-aware HTTP login brute-forcers using `passwords.txt` / `users.txt` |
| `TerminalOpening.sh` | Bash | Multi-terminal workspace launcher |

> ⚠️ **Lab & Educational Use Only:** Designed for local DVWA and intentionally vulnerable test targets (`testphp.vulnweb.com`).