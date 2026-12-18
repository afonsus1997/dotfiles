#!/usr/bin/env bash
# Keep the desktop responsive when RAM runs out - without killing anything
# automatically (some apps hold work that must not be lost).
#
# Without this, the machine thrashes the swapfile on disk long before the
# kernel's own OOM killer acts: screen frozen, only a TTY + pkill gets you out.
#
#   1. zram      - compressed swap in RAM, tried before the swapfile, so
#                  swapping is fast instead of a disk stall. Effectively adds
#                  several GB of headroom.
#   2. SysRq F   - manual escape hatch: Alt+PrintScreen+F runs the kernel OOM
#                  killer once, from a frozen desktop, no TTY needed. Only when
#                  you press it.
#   3. mem-warn  - user service (home/.local/bin/mem-warn) that notifies when
#                  memory is running low, so you close something yourself.
#                  Installed without sudo; enabled at the end of this script.
#
# Ubuntu/Mint. Safe to re-run.
set -euo pipefail

sudo apt install -y systemd-zram-generator

# --- 1. zram ----------------------------------------------------------------
# Half of RAM, capped at 8 GiB, zstd. Priority 100 beats the swapfile's -2, so
# the swapfile is only used once zram is full.
sudo tee /etc/systemd/zram-generator.conf >/dev/null <<'EOF'
[zram0]
zram-size = min(ram / 2, 8192)
compression-algorithm = zstd
swap-priority = 100
EOF
sudo systemctl daemon-reload
sudo systemctl start systemd-zram-setup@zram0.service

# --- 2. sysctl --------------------------------------------------------------
# swappiness 100: with zram, swapping out idle pages is cheap, so do it earlier
#   rather than evicting file cache (which is what makes the desktop stall).
# page-cluster 0: zram has no seek cost, read single pages, not 8 at a time.
# sysrq 240: Ubuntu's 176 plus 64, the bit that enables Alt+SysRq+F (OOM kill).
sudo tee /etc/sysctl.d/90-oom-protection.conf >/dev/null <<'EOF'
vm.swappiness = 100
vm.page-cluster = 0
kernel.sysrq = 240
EOF
sudo sysctl --system >/dev/null

# --- 3. mem-warn (user service, no sudo) -------------------------------------
systemctl --user daemon-reload
systemctl --user enable --now mem-warn.service

echo
echo "== Result =="
swapon --show
sysctl vm.swappiness vm.page-cluster kernel.sysrq
systemctl --user is-active mem-warn.service
