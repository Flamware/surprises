#!/bin/sh
# Demarre Tailscale et affiche un QR code de connexion.
main() {
  sudo systemctl start tailscaled || { echo "ECHEC demarrage"; return 1; }
  sudo tailscale up --qr || { echo "ECHEC connexion"; return 1; }
  echo OK
}
main
