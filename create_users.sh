#!/bin/bash

# Kontrollera root
if [ "$UID" -ne 0 ]; then
    echo "Fel: Scriptet måste köras som root."
    exit 1
fi

# Kontrollera argument
if [ $# -eq 0 ]; then
    echo "Lägg till minst en parameter."
    exit 1
fi

# Skapa alla användare och mappar

for USERNAME in "$@"
do
    useradd -m "$USERNAME"

    HOME_DIR="/home/$USERNAME"

    mkdir -p "$HOME_DIR/Documents"
    mkdir -p "$HOME_DIR/Downloads"
    mkdir -p "$HOME_DIR/Work"

    chmod 700 "$HOME_DIR/Documents"
    chmod 700 "$HOME_DIR/Downloads"
    chmod 700 "$HOME_DIR/Work"

    chown -R "$USERNAME:$USERNAME" "$HOME_DIR"
done

#  Skapa welcome.txt

for USERNAME in "$@"
do
    WELCOME_FILE="/home/$USERNAME/welcome.txt"

    echo "Välkommen $USERNAME" > "$WELCOME_FILE"
    echo "" >> "$WELCOME_FILE"
    echo "Andra användare i systemet:" >> "$WELCOME_FILE"

    cut -f1 /etc/passwd >> "$WELCOME_FILE"

    chown "$USERNAME:$USERNAME" "$WELCOME_FILE"
done

echo "Användaren skapades."