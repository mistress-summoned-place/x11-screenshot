#!/bin/bash

# Directory to save screenshots
DIR="$HOME/YOUR_SCREENSHOTS_DIR_HERE"
mkdir -p "$DIR"

# Base filename
BASENAME="prtsc"
EXT="png"
i=1

# Find the next available numbered filename
while [[ -e "$DIR/${BASENAME}-$(printf "%02d" "$i").$EXT" ]]; do
  ((i++))
done
FILENAME="$DIR/${BASENAME}-$(printf "%02d" "$i").$EXT"

# Take an interactive screenshot; cancelling falls back to full screen
if ! maim -s -u "$FILENAME"; then
    maim -u "$FILENAME"
fi

# Verify the screenshot was actually saved
if [[ ! -s "$FILENAME" ]]; then
    notify-send -u critical "Screenshot failed" "No image was saved."
    exit 1
fi

# Notify user that screenshot was taken
notify-send "Screenshot saved" "$FILENAME"

# Optional rename and GIMP launch via a single Zenity form
if command -v zenity >/dev/null 2>&1; then
    RESULT=$(GTK_THEME="YOUR_GTK_THEME_HERE" zenity --forms \
        --title="Screenshot Taken" \
        --text="Optional name & action (auto-closes in 30s):" \
        --add-entry="Name (optional)" \
        --add-combo="Action" --combo-values="Save only|Edit in GIMP" \
        --timeout=30)

    EXIT_CODE=$?

    if [[ $EXIT_CODE -eq 0 ]]; then
        CUSTOM_NAME=$(echo "$RESULT" | cut -d'|' -f1)
        ACTION=$(echo "$RESULT" | cut -d'|' -f2)

        # Sanitize and rename without the prtsc-XX prefix if a name was entered
        CLEAN_NAME=$(echo "$CUSTOM_NAME" | tr ' /' '-' | tr -cd '[:alnum:]_-')
        if [[ -n "$CLEAN_NAME" ]]; then
            NEW_FILENAME="$DIR/${CLEAN_NAME}.$EXT"
            # Avoid overwriting if a file with that custom name already exists
            n=2
            while [[ -e "$NEW_FILENAME" ]]; do
                NEW_FILENAME="$DIR/${CLEAN_NAME}-$(printf "%02d" "$n").$EXT"
                ((n++))
            done
            mv "$FILENAME" "$NEW_FILENAME"
            FILENAME="$NEW_FILENAME"
        fi

        # Launch GIMP in background and let the script exit immediately
        if [[ "$ACTION" == "Edit in GIMP" ]]; then
            gimp "$FILENAME" >/dev/null 2>&1 &
        fi
    fi
fi

exit 0
