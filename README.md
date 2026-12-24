# Ansible Lab

Environnement Ansible prêt à l'emploi dans GitHub Codespaces, pour les TP et formations.

| Machine | Rôle | Adresse |
| :--- | :--- | :--- |
| Le terminal du codespace | Poste de contrôle : Ansible s'installe ici | |
| `node01` | Machine à gérer | `172.28.0.11` |
| `node02` | Machine à gérer | `172.28.0.12` |

`node01` et `node02` sont des Ubuntu 24.04 avec systemd et SSH.

## Démarrer

1. Cliquer sur **Use this template** puis **Open in a codespace** (machine 2 cœurs).
2. Attendre le message `Prêt.` dans le terminal (quelques minutes la première fois).
3. Vérifier :

```bash
ssh root@node01
```

Mot de passe : `ansible`. Il ne sert que dans ce lab : les machines ne sont joignables que depuis le codespace.

## Ouvrir une application dans le navigateur

Le port 80 des machines apparaît dans l'onglet **Ports** de VS Code : 8081 pour `node01`, 8082 pour `node02`. La page s'affiche quand un serveur web est installé sur la machine.

## Repartir de zéro

Les deux machines sont supprimées puis recréées. Le travail fait dessus est perdu.

```bash
docker rm -f node01 node02
bash .devcontainer/start-nodes.sh
```

## Quota

Votre compte GitHub gratuit donne 120 heures-cœur par mois, soit 60 h sur une machine 2 cœurs.
Arrêtez le codespace à la fin de chaque séance et supprimez ceux que vous n'utilisez plus.
