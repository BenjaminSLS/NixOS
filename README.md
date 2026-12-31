<div align="center">

# NixOS - Declarative NixOS Configuration

![NixOS](https://img.shields.io/badge/NixOS-Stable-blue)
![Flakes](https://img.shields.io/badge/Nix-Flakes-informational)
![License: MIT](https://img.shields.io/badge/License-MIT-green)

*A declarative [NixOS](https://nixos.org) desktop built using [Flakes](https://wiki.nixos.org/wiki/Flakes) and [Home Manager](https://wiki.nixos.org/wiki/Home_Manager) with the [DMS](https://danklinux.com/) desktop and [Niri](https://niri-wm.github.io/niri/) Wayland compositor.  The system — packages, services, dotfiles, and user environment — is defined in code and rebuilt atomically from a pinned `flake.lock` file.*

</div>

## Desktop Screenshots
![Screenshot 01](./screenshots/screenshot_01.png)
![Screenshot 02](./screenshots/screenshot_02.png)

## The Stack

| Area | Tools |
| --- | --- |
| Operating System | NixOS |
| Kernel | Linux |
| Desktop | Dux-Shell using Niri |
| Config Management | configuration.nix, Home Manager, Flakes |
| Programming Languages | [Nix](https://nix.dev/tutorials/nix-language.html) |
| Development Tools | [Zed](https://zed.dev/), [Helix](https://helix-editor.com/) |
| System Navigation | [Rio](https://rioterm.com/), [Nushell](https://www.nushell.sh/), [Zoxide](https://github.com/ajeetdsouza/zoxide) |

## Structure

```text
syste_files
├── .git/
├── flake.nix                          # Inputs + outputs
├── flake.lock                         # Pinned dependency versions
├── public/                            # Publicly available NixOS configuration
│   ├── system/
│   │   ├── configuration.nix          # System-wide config
│   │   └── modules/                   # Reusable NixOS modules
│   │       ├── desktops.nix           # All desktops and/or window manages
│   │       └── system_files.nix       # System-wide packages
│   └── users/
│       └── primary/
│           ├── home.nix               # User-specific home-manager config
│           └── modules/
│               ├── programming.nix    # store all programming related software/services
│               └── user_packages.nix  # Store all user specific packages
└── private/                           # Personal information meant to be kept private
    ├── personal.nix                   # Personal information
    ├── private-packages.nix           # Private packages
    └── system/
        └── hardware-configuration.nix # Your hardware configuration file
```

## System Design

### Flakes

I placed the entire system into a flake as I prefer being able to access everything within a single directory.

### System and User Configurations

The overall system is managed through the configuration.nix file located at /home/{username}/system_files/public.
Every user's home.nix configuration file can be managed in a subdirectory of /system_files/public/users or kept in their own directory if there is no need for reproducibility.

### DMS and Niri

I chose DMS and Niri as I like having a more keyboard-oriented approach to my workflow and having my system settings within a configuration file that can be moved from system to system without the need for reconfiguration.

## Why NixOS

I have enjoyed using NixOS since I rebuilt my first configuration several years ago.  The depth of the system it allows you to create has only provided me with an ever-increasing drive to learn more about operating systems and programming languages as time goes on.

## Installing NixOS

### Using NixOS-Build

Download 'system_builder.py' [NixOS-Build](https://github.com/BenjaminSLS/NixOS-Build)

Set requested information (All available online in NixOS docs/Linux forums)

Move to your systems directory and rebuild your system 'sudo nixos-rebuild switch .#"hostname"'

Done!

## License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.

Copyright (c) 2026- Benjamin (Ben) LaShell
