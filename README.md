# nixos-thinkpad

Flake-based NixOS configuration for a development ThinkPad (nixos-unstable + home-manager + nixos-hardware).

## What's included

| Area | Contents |
| --- | --- |
| AI coding agents | Claude Code (`claude`), OpenAI Codex CLI (`codex`) |
| Networking | Tailscale (tailnet trusted in firewall), NetworkManager, OpenSSH (keys only), Avahi/mDNS |
| Editors | Vim (home-manager config: gruvbox, fzf, fugitive, gitgutter, surround…), Neovim, VS Code |
| Remote desktop | TigerVNC (`vncviewer`), KRDC, Remmina (VNC/RDP/SPICE), FreeRDP |
| Languages | Python 3 + uv + ruff, Node 22 + pnpm + bun, Go + gopls, Rust (rustup), JDK 21, Zig, C/C++ (gcc, clang-tools, cmake, meson, ninja) |
| Tooling | git, gh, lazygit, delta, direnv + nix-direnv, nix-ld, gdb, lldb, valgrind, strace, ripgrep, fd, fzf, jq, yq, bat, eza, tmux, btop, just, shellcheck, httpie, kubectl, k9s, terraform |
| Containers / VMs | Docker (+ compose), libvirt + virt-manager, QEMU |
| Desktop | KDE Plasma 6 (Wayland, SDDM), PipeWire, Bluetooth, printing, Firefox, Chromium, Ghostty, Nerd Fonts |
| ThinkPad | nixos-hardware ThinkPad profile, fwupd (BIOS updates), thermald, power-profiles-daemon, fingerprint reader, TrackPoint, zram, fstrim |

## Layout

```
flake.nix                        # inputs + nixosConfigurations.thinkpad
hosts/thinkpad/default.nix       # boot, locale, user, nix settings
hosts/thinkpad/hardware-configuration.nix  # PLACEHOLDER: regenerate on the machine
modules/desktop.nix              # Plasma, audio, fonts, GUI apps, VNC clients
modules/laptop.nix               # power, firmware, fingerprint, trackpoint
modules/networking.nix           # Tailscale, SSH, firewall
modules/development.nix          # Claude Code, Codex, compilers, CLI tools
modules/virtualisation.nix       # Docker, libvirt
home/default.nix                 # home-manager: zsh, vim, git, tmux, ssh
```

## Install

1. Boot the NixOS installer, partition and mount the disk at `/mnt` (EFI partition at `/mnt/boot`).
2. Clone and generate hardware config:
   ```sh
   nix-shell -p git
   git clone https://github.com/danielwolber-wood/nixos-thinkpad /mnt/etc/nixos-thinkpad
   cd /mnt/etc/nixos-thinkpad
   nixos-generate-config --root /mnt --show-hardware-config > hosts/thinkpad/hardware-configuration.nix
   git add -A
   ```
3. Install:
   ```sh
   nixos-install --flake .#thinkpad
   nixos-enter --root /mnt -c 'passwd daniel'
   ```
4. After first boot, move the repo to `~/nixos-thinkpad`, then:
   ```sh
   sudo tailscale up
   gh auth login
   claude      # sign in to Claude Code
   codex       # sign in to Codex
   fprintd-enroll
   ```

## Customise before installing

- **Username / hostname**: `username` and `hostname` in `flake.nix`.
- **ThinkPad model**: swap `nixos-hardware.nixosModules.lenovo-thinkpad` in `flake.nix` for your model's module (e.g. `lenovo-thinkpad-t14-amd-gen4`, `lenovo-thinkpad-x1-11th-gen`). [Full list](https://github.com/NixOS/nixos-hardware/blob/master/flake.nix).
- **Time zone**: `time.timeZone` in `hosts/thinkpad/default.nix`.
- **Git identity**: `user.name` / `user.email` in `home/default.nix`.

## Day to day

```sh
rebuild   # sudo nixos-rebuild switch --flake ~/nixos-thinkpad#thinkpad
update    # nix flake update, then rebuild
nix fmt   # format the .nix files
```
