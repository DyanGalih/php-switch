#!/bin/bash
# Simple PHP version switcher for Ubuntu/Debian

show_help() {
    cat <<EOF
Usage: $0 {list|use <version>|--help}

Commands:
  list              List installed PHP versions and show the current active version
  use <version>     Switch to a specific PHP version (e.g. 8.3)
  --help, help      Show this help message

Examples:
  $0 list
  $0 use 8.3
  $0 use 8.2
EOF
}

case "$1" in
    list)
        echo "Installed PHP versions:"
        ls /usr/bin/php* | grep -E 'php[0-9]+\.[0-9]+' | awk -F'/' '{print $NF}'
        echo
        echo "Current PHP:"
        php -v | head -n 1
        ;;
    use)
        if [ -z "$2" ]; then
            echo "Error: missing version number."
            echo "Try '$0 --help' for usage."
            exit 1
        fi
        if [ -x "/usr/bin/php$2" ]; then
            sudo update-alternatives --set php /usr/bin/php$2
            echo "✅ Switched to PHP $2"
            php -v | head -n 1
        else
            echo "❌ PHP $2 is not installed!"
        fi
        ;;
    --help|help)
        show_help
        ;;
    *)
        echo "Unknown command: $1"
        echo "Try '$0 --help' for usage."
        ;;
esac

