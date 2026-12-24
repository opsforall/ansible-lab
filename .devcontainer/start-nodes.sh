#!/usr/bin/env bash
# Exécuté à chaque démarrage du codespace : crée ou relance node01 et node02
set -uo pipefail
cd "$(dirname "$0")" || exit 1

echo "Attente de Docker..."
for _ in $(seq 1 60); do docker info >/dev/null 2>&1 && break; sleep 2; done
docker info >/dev/null 2>&1 || { echo "Docker ne répond pas : relancez le codespace"; exit 1; }

# Sans cette ligne, les machines n'ont pas accès à Internet dans un codespace
sudo iptables-legacy -P FORWARD ACCEPT 2>/dev/null || true

# Machines déjà créées : on les relance telles quelles, sans perdre le travail
if docker container inspect node01 node02 >/dev/null 2>&1; then
  docker start node01 node02 >/dev/null || exit 1
else
  # --no-recreate : si une seule machine manque, l'autre garde son travail
  { docker build -t ansible-lab-node node && docker compose up -d --no-recreate; } || { echo "Échec de création des machines"; exit 1; }
fi

# Noms des machines (le fichier est remis à zéro à chaque démarrage)
for h in "172.28.0.11 node01" "172.28.0.12 node02"; do
  grep -qxF "$h" /etc/hosts || echo "$h" | sudo tee -a /etc/hosts >/dev/null
done

ok=1
for n in node01 node02; do
  for i in $(seq 1 30); do
    if timeout 2 bash -c "</dev/tcp/$n/22" 2>/dev/null; then echo "$n : SSH prêt"; break; fi
    if [ "$i" -eq 30 ]; then echo "$n : SSH ne répond pas (docker logs $n)"; ok=0; fi
    sleep 1
  done
done

[ "$ok" -eq 1 ] || exit 1
echo
echo "Prêt. Connexion : ssh root@node01 (mot de passe : ansible)"
