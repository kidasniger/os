# OS

OS leger : noyau Linux + BusyBox (Buildroot) + llama.cpp (b9222) + modele Qwen 3.5 4B (Q4_K_M) embarque.
Il demarre directement sur un chat IA en terminal, hors ligne.

Cible : PC x86_64 avec AVX2 (teste pour Intel Core i5-4210U, 8 Go de RAM), demarrage UEFI.

## Obtenir l'image

1. GitHub, onglet **Actions**, dernier run de **Build OS** (vert), telecharger l'artefact `os-img`.
2. Extraire `os.img` (environ 3,4 Go).

## Ecrire sur une cle USB (4 Go minimum, 8 Go conseille)

- **Rufus** : choisir `os.img`, puis mode **Image DD** quand il le propose.
- ou **balenaEtcher** : Flash from file.

Attention : la cle est entierement effacee.

## Demarrer

1. Verifier que le PC est en UEFI : Windows + R, `msinfo32`, ligne "Mode BIOS" = UEFI.
2. Desactiver **Secure Boot** dans le BIOS (le noyau n'est pas signe).
3. Demarrer sur la cle (touche du menu de demarrage : F12, Echap, F9 ou F10 selon la marque).
4. Attendre le chargement du modele, puis ecrire dans le chat.

Windows n'est pas modifie : l'OS tourne depuis la cle.

## Utilisation

- `/exit` ou Ctrl+C : quitter le chat. Un menu propose Entree (relancer), `s` (shell), `p` (eteindre).
- `/regen` : regenerer la derniere reponse.

## Structure

- `configs/os_defconfig` : configuration Buildroot
- `package/llama-cpp/` : paquet Buildroot (llama-cli et llama-server, AVX2)
- `board/os/` : fragment noyau, overlay (inittab, script `ai-start`), generation de l'image
- `.github/workflows/build.yml` : compilation + test de demarrage QEMU

## Limites actuelles

- Clavier en QWERTY, pas de reseau, pas de wifi.
- Demarrage UEFI uniquement.
- Mode texte seulement (interface graphique prevue ensuite).
