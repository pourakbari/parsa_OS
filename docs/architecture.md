# PARSA OS architecture

## Layer model

1. **Hardware** — CPU, memory, storage, graphics and network devices.
2. **Debian base** — Linux kernel, systemd, APT, Debian packages and repositories.
3. **PARSA configuration** — default packages, system settings, locale defaults and build automation.
4. **PARSA desktop** — XFCE layout, GTK theme, icons, wallpaper and login presentation.
5. **PARSA tools** — future first-party utilities packaged independently from the base system.

## Initial implementation

The first alpha uses Debian live-build and Debian package repositories. It is a Debian-derived distribution, not an independent kernel or a Debian fork.

## Future separation

PARSA-specific software should be distributed as separately versioned Debian packages. A signed APT repository can be considered after package ownership, signing-key custody, update policy and security maintenance are defined.
