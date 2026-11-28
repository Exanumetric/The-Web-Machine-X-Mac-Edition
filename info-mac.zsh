#!/bin/zsh
# The Web Machine X
# Mac Edition - Zsh Environment Module
# Version: 0.1

WMX_NAME="The Web Machine X"
WMX_EDITION="Mac Edition"
WMX_SHELL="Zsh"
WMX_VERSION="0.1"

wmx_banner() {
    echo "================================"
    echo " $WMX_NAME"
    echo " $WMX_EDITION"
    echo " Shell: $WMX_SHELL"
    echo " v$WMX_VERSION "
    echo "================================"
}

wmx_system() {
    echo "System Information"
    echo "------------------"
    echo "Hostname: $(hostname)"
    echo "User: $USER"
    echo "Shell: $SHELL"
    echo "Home: $HOME"
    echo "Directory: $PWD"
}


wmx_platform() {
    case "$(uname -s)" in
        Darwin)
            echo "Platform: macOS"
            ;;
        Linux)
            echo "Platform: Linux"
            ;;
        FreeBSD|OpenBSD|NetBSD|DragonFly)
            echo "Platform: BSD"
            ;;
        *)
            echo "Platform: Unknown ($(uname -s))"
            ;;
    esac
}

wmx_architecture() {
    echo "Architecture: $(uname -m)"
}

wmx_date() {
    echo "Date: $(date)"
}

wmx_help() {
    echo "Available commands:"
    echo "  banner"
    echo "  system"
    echo "  platform"
    echo "  architecture"
    echo "  date"
    echo "  help"
}

wmx_main() {
    case "$1" in
        banner) wmx_banner ;;
        system) wmx_system ;;
        platform) wmx_platform ;;
        architecture) wmx_architecture ;;
        date) wmx_date ;;
        help|"") wmx_help ;;
        *) echo "Unknown command: $1"; return 1 ;;
    esac
}

wmx_main "$1"