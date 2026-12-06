# PARSA OS

**A minimal, Debian-based Linux distribution.**

PARSA OS is an independent distribution project built on Debian. The first milestone is a reproducible, bootable live ISO with XFCE, a restrained monochrome identity, Persian/English locale support, and a small set of useful system tools.

> Status: early development / Alpha 0.1 scaffold. This repository does not yet contain a finished operating system.

## Initial technical decisions

- Base: Debian stable (initial default: trixie; verify current support before each release)
- Architecture: amd64
- Desktop: XFCE
- Display manager: LightDM
- Init: systemd
- Package manager: APT
- Build system: Debian live-build

## Repository layout

- `auto/` — live-build automation
- `config/package-lists/` — packages included in the ISO
- `config/includes.chroot/` — files copied into the live filesystem
- `branding/` — original logos, wallpapers, icons and themes
- `docs/` — architecture and build documentation
- `scripts/` — helper scripts
- `.github/workflows/` — automated ISO build

## Build

Use a disposable Debian stable VM or CI runner, not your everyday installation.

```bash
sudo apt update
sudo apt install --yes live-build debootstrap xorriso squashfs-tools
sudo ./scripts/build-iso.sh
```

A comfortable build host has at least 2 CPU cores, 8 GB RAM and 40 GB free disk space. These are recommendations, not hard minimums.

Set a different Debian codename:

```bash
sudo PARSA_DEBIAN_CODENAME=trixie ./scripts/build-iso.sh
```

The generated ISO should appear in the repository root. Validate it in a virtual machine before considering installation on physical hardware.

## Safety and scope

- The initial target is a live image; installation support must be tested separately.
- Back up important data before any real installation.
- Do not disable security updates or essential security controls to improve appearance.
- PARSA OS is Debian-derived, not an independent kernel or a Debian fork.
- Third-party software, assets, fonts and trademarks retain their own licenses and terms.

## Roadmap

See [docs/roadmap.md](docs/roadmap.md).

## License

Project-authored scripts and configuration are offered under GPL-3.0-or-later. Third-party components retain their respective licenses.
