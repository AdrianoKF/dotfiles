plugins+=(systemd)

if [[ -x /usr/bin/pacman ]]; then
    plugins+=(archlinux)
fi