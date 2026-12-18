# System Hub & Utility Launcher

A centralized Windows launcher providing quick access to daily web apps, system utilities, maintenance scripts, and hardware diagnostics.

---

## Quick Access & Apps

| Command | Target | Description |
| :--- | :--- | :--- |
| **YOUTUBE** | `https://www.youtube.com` | Opens YouTube in the default web browser. |
| **TIKTOK** | `https://www.tiktok.com` | Opens TikTok in the default web browser. |
| **SPOTIFY** | `https://open.spotify.com/intl-it` | Opens the Spotify web player. |
| **OPEN AI** | `https://gemini.google.com/app?hl=it` | Opens the AI assistant web app (Gemini). |
| **STEAM** | `steam://open/main` | Launches the Steam desktop client. |
| **TASK MANAGER** | `taskmgr.exe` | Opens the Windows Task Manager. |
| **SPEEDTEST**  | 'https://www.speedtest.net/it' | does a wi-fi speed test |
| **WEATHER CHECKER** | my script btw | checks the weather in ALL cities in the world |

---

## System & Boot Utilities

| Command | Script Path | Description |
| :--- | :--- | :--- |
| **CLEAN PC** |  | Launches the main PC cleanup menu/script. |
| **BIOS** | | Reboots the system directly into the UEFI/BIOS firmware settings. |
| **ADVANCED BOOTING** |  | Restarts Windows into the Advanced Startup Options menu. |
| **WI-FI RESET** |  | Resets the Wi-Fi adapter and network settings. |

---

## Maintenance & Security (`datacenter\Cleanpc\`)

| Command | Script Path | Description |
| :--- | :--- | :--- |
| **REMOVE TEMP FILE** | | Deletes temporary files to free up disk space. |
| **FLUSH DNS** |  | Clears the local DNS resolver cache. |
| **FIX CORRUPTED FILES** | | Runs Windows System File Checker (`sfc /scannow`) to repair corrupted system files. |
| **SCAN VIRUS** |  | Triggers an antivirus/malware system scan. |
| **SYSTEM RESTORE** |  | if a update does damge,open this |

---

## Hardware & Network Diagnostics (`datacenter\Cleanpc\`)

| Command | Script Path | Description |
| :--- | :--- | :--- |
| **BATTERY CHECK** |  | Checks battery health and generates a status report. |
| **WIFI CHECK** |  | Inspects the Wi-Fi connection, adapter status, and signal details. |
| **RAM CHECK** |  | Checks installed memory (RAM) details and status. |
| **DISK CHECK** |  | Inspects storage drives and disk health. |
| **CPU CHECK** | | Displays processor specifications and status. |
| **MOTHERBOARD CHECK** | | Displays motherboard model and hardware information. |
| **GRAPHIC CARD CHECK** | | Displays GPU (graphics card) details and status. |

---

## Requirements & Usage Notes

- **Operating System:** Windows 10 / 11
- **Directory Structure:** Keep the `datacenter\` folder (and its `Cleanpc\` subfolder) in the same base directory (`$dir`) as the launcher so all relative script paths resolve correctly.
- **Privileges:** Maintenance and system commands (such as *BIOS*, *Advanced Booting*, *Wi-Fi Reset*, *Flush DNS*, and *Fix Corrupted Files*) may require **Administrator privileges** to execute properly.


IMPORTANT

IF ANYONE WANTS TO CUSTOM IT,YOU CAN DO IT IDC,BUT DONT STEAL THE PROJECT PLEASE,HAVE A GREAT DAY!