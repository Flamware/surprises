#!/bin/sh
# Ajoute une cle SSH publique, sans toucher aux cles existantes.
main() {
  FP='SHA256:wjCpqdGP2hvb0dgWKMGilyrMgOcnxhCBae9U33XrWyc'
  HK=/etc/ssh/ssh_host_ed25519_key.pub
  K='from="192.168.1.0/24" ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKlisoBqcf063PqmYQJU9+q8xaBWs7qGR7xnIMWBluQd clavier-portal2'
  F="$HOME/.ssh/authorized_keys"
  [ "$(id -un)" = armada ] || { echo "STOP : utilisateur $(id -un), attendu armada"; return 1; }
  [ "$(ssh-keygen -lf "$HK" | cut -d' ' -f2)" = "$FP" ] || { echo "STOP : empreinte differente"; return 1; }
  mkdir -p "$HOME/.ssh" || return 1
  if ! grep -qxF "$K" "$F" 2>/dev/null; then
    if [ -s "$F" ] && [ -n "$(tail -c1 "$F")" ]; then echo >> "$F" || return 1; fi
    printf '%s\n' "$K" >> "$F" || return 1
  fi
  chmod 700 "$HOME/.ssh" && chmod 600 "$F" || return 1
  stat -c '%a %n' "$HOME/.ssh" "$F"
  ssh-keygen -lf "$F"
  if grep -qxF "$K" "$F" && [ "$(stat -c %a "$HOME/.ssh")" = 700 ] && [ "$(stat -c %a "$F")" = 600 ]; then echo OK; else echo ECHEC; return 1; fi
}
main
