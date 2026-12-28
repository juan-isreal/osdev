#!/bin/bash
set -euo pipefail

if [ $# -lt 1 ]; then
    echo "Usage: ./vm.sh <file.bin|file.img|file.iso|file.qcow2> [ram_in_mb]"
    exit 1
fi

FILE="$1"
RAM="${2:-1024}"

if [ ! -f "$FILE" ]; then
    echo "Error: File '$FILE' not found."
    exit 1
fi

EXT=$(echo "${FILE##*.}" | tr '[:upper:]' '[:lower:]')

ARGS=(
    -m "$RAM"
    -vga std
    -display cocoa
)

case "$EXT" in
    iso)
        ARGS+=(-cdrom "$FILE" -boot d)
        ;;
    bin|img)
        ARGS+=(-drive "file=$FILE,format=raw,index=0,media=disk")
        ;;
    qcow2)
        ARGS+=(-drive "file=$FILE,format=qcow2,index=0,media=disk")
        ;;
    *)
        echo "Unsupported file extension: .$EXT"
        exit 1
        ;;
esac

echo "Starting QEMU with $FILE ($RAM MB RAM)..."
qemu-system-x86_64 "${ARGS[@]}"
