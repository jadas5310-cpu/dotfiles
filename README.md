# Debian 13 Dotfiles

Personal shell configurations, editor settings, and user-level `systemd` templates for Debian 13 (Trixie).

## Included Files

* **`bashrc`:** Custom `PATH` (`~/scripts`) and terminal preferences.
* **`nanorc`:** Line numbers, auto-indentation, and syntax highlighting for `nano`.
* **`systemd/`:** User-level `klog-check.service` and `klog-check.timer` units.
* **`restore.sh`:** Automated POSIX setup script that symlinks these configurations into `$HOME` and reloads `systemd` user timers.

## Quick Restore



