<div align="center">

# :octopus: [mains-hum] / nix-hypr
`My main configuration on hyprland NixOS`

<p align="center">
  <img src="https://img.shields.io/github/repo-size/kunqas/configs-for-nix?style=for-the-badge&logo=github&color=81a1c1&logoColor=white" alt="Repo Size" />
  <img src="https://img.shields.io/badge/NixOS-Unstable-5277C3?style=for-the-badge&logo=nixos&logoColor=white" alt="NixOS" />
  <img src="https://img.shields.io/badge/WM-Hyprland-00ADD8?style=for-the-badge&logo=wayland&logoColor=white" alt="Hyprland" />
  <img src="https://img.shields.io/github/license/kunqas/configs-for-nix?style=for-the-badge&color=ebcb8b" alt="License" />
</p>

---
<div align="left">
## :cow2: Core Stack

| Component | Software |
| :--- | :--- |
| **WM** | `Hyprland` |
| **Shell** | `NuShell` |
| **Terminal** | `Foot` |
| **IDE** | `Helix` |
| **Bar** | `Waybar` |
| **Launcher** | `Fuzzel` |
| **File Manager** | `Yazi` |
| **Browser** | `LibreWolf` |
| **MP3 Player** |`Synapse`|
| **Wallpaper** |`swww`|
| **Wallpaper Convertor** |`gowall`|

---

## :crocodile: Navigation
| Keybind | Action | Keybind | Action |
| :--- | :--- | :--- | :--- |
| `Caps Lock + E/Ret` | Foot | `Caps Lock + Q` | Kill |
| `Caps Lock + R` | Fuzzel | `Caps Lock + F` | Fullscreen |
| `Super + Alt + Shift + Q` | PowerOff | `Caps Lock + W` | LibreWolf |
| `Caps Lock + Space` | Layout | `Alt + Shift + S` | Screenshot |
| `Caps Lock + D` | Kotatogram | `Caps Lock + A` | Steam |

---

## :whale2: Installation

### Prerequisites

- Fresh NixOS installation
- Username: `nixos` **(recommended)**
- Basic understanding of Nix flakes

```bash
# Install git
> sudo nano /etc/nixos/configuration.nix

# Add to systemPackages: git
> sudo nixos-rebuild switch

# Clone this repository
> mkdir Pictures
> git clone https://github.com/mains-hum/nix-hypr.git
> cd ~/nix-hypr/nixos

# Copy configuration files
> sudo rm -rf /etc/nixos/configuration.nix
> sudo cp -a home/ img/ modules/ configuration.nix flake.lock flake.nix /etc/nixos

# Rebuild
> sudo nixos-rebuild switch --flake /etc/nixos#nixos

# Reboot your system
> reboot
```

---

<div align="center">
 :blowfish: Star this repo if you find it helpful!
Made with by mains-hum
</div>

---

##  :ram: License

nix-dotf  Copyright (C) 2025-2040  mains-hum

See the [LICENSE](LICENSE) file for details.

</div>


