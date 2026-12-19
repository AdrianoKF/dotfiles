plugins+=(systemd)

if [[ -x /usr/bin/pacman ]]; then
    plugins+=(archlinux)
fi

# Hyprland Nvidia fixes (2025-09-05)
export WLR_NO_HARDWARE_CURSORS=1
export WLR_RENDERER=vulkan
export __GLX_VENDOR_LIBRARY_NAME=nvidia
