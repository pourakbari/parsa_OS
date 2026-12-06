# Building PARSA OS

## Host requirements

Use a Debian stable machine or disposable virtual machine. For a comfortable build, allow at least 2 CPU cores, 8 GB RAM and 40 GB free disk space. These are practical recommendations, not hard minimums.

## Dependencies

```bash
sudo apt update
sudo apt install --yes live-build debootstrap xorriso squashfs-tools
```

## Build

```bash
sudo ./scripts/build-iso.sh
```

The first build downloads packages and requires internet access.

## Virtual-machine test

Create a new VM with 2 virtual CPUs and 2–4 GB RAM. Attach the generated ISO as virtual optical media and boot the live session first. Do not select an installation target on a computer containing important data.

## Alpha limitations

- Branding is a placeholder.
- Package lists are a starting point and must be validated by an actual build.
- The live image is not certified for installation or daily use.
- Hardware support varies; additional firmware may be needed on some devices.
