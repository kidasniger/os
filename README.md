# OS

OS léger : noyau Linux + BusyBox (Buildroot) + llama.cpp + modèle Qwen2.5-1.5B-Instruct (Q4_K_M) embarqué.
Il démarre directement sur un chat IA en terminal, hors ligne.

Cible : PC x86_64 avec AVX2 (testé pour Intel Core i5-4210U, 8 Go de RAM), démarrage UEFI.

## Obtenir l'image

1. GitHub → onglet **Actions** → dernier run de **Build OS** (vert) → télécharger l'artefact `os-img`.
2. Extraire `os.img` (environ 1,7 Go).

## Écrire sur une clé USB (4 Go minimum)

- **Rufus** : choisir `os.img`, puis mode **Image DD** quand il le propose.
- ou **balenaEtcher** : Flash from file.

Attention : la clé est entièrement effacée.

## Démarrer

1. Vérifier que le PC est en UEFI : Windows + R, `msinfo32`, ligne « Mode BIOS » = UEFI.
2. Désactiver **Secure Boot** dans le BIOS (le noyau n'est pas signé).
3. Démarrer sur la clé (touche du menu de démarrage : F12, Échap, F9 ou F10 selon la marque).
4. Attendre le chargement du modèle, puis écrire dans le chat.

Windows n'est pas modifié : l'OS tourne depuis la clé.

## Structure

- `configs/os_defconfig` : configuration Buildroot
- `package/llama-cpp/` : paquet Buildroot pour llama-cli (AVX2)
- `board/os/` : fragment noyau, overlay (inittab, script `ai-start`), génération de l'image
- `.github/workflows/build.yml` : compilation + test de démarrage QEMU

## Limites actuelles

- Clavier en QWERTY, pas de réseau, pas de wifi.
- Démarrage UEFI uniquement.
