#!/usr/bin/env bash
set -u

WALLPAPER_DIR="${HOME}/wallpapers"
CACHE_DIR="${HOME}/.cache"
QUEUE_FILE="${CACHE_DIR}/wallpaper-queue.txt"
LOCK_FILE="${CACHE_DIR}/wallpaper-queue.lock"

mkdir -p "${CACHE_DIR}"

refill_queue() {
    find -L "${WALLPAPER_DIR}" -type f \
        \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.webp' -o -iname '*.gif' \) \
        | shuf > "${QUEUE_FILE}"
}

next_wallpaper() {
    local img=""
    (
        flock -x 200
        if [ ! -s "${QUEUE_FILE}" ]; then
            refill_queue
        fi

        img="$(head -n 1 "${QUEUE_FILE}")"
        if [ -n "${img}" ]; then
            sed -i '1d' "${QUEUE_FILE}"
        fi

        if [ -n "${img}" ] && [ -f "${img}" ]; then
            awww img "${img}" \
                --transition-type any \
                --transition-step 11 \
                --transition-angle 90 \
                --transition-duration 2 \
                --transition-fps 60 >/dev/null 2>&1
        fi
    ) 200>"${LOCK_FILE}"
}

case "${1:-next}" in
    --daemon)
        while true; do
            sleep 30
            next_wallpaper
        done
        ;;
    --next|next)
        next_wallpaper
        ;;
    *)
        echo "Usage: $0 [--next|--daemon]" >&2
        exit 1
        ;;
esac
