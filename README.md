# localrepo

Kleines Gentoo-Overlay fuer lokale Pakete. Aktuell enthaelt es nur:

- `media-fonts/hack-nerd-font`

Das Ebuild installiert Hack Nerd Font aus den offiziellen Nerd-Fonts-Releases.

## In Gentoo einbinden

Als `root` das Repository nach `/var/db/repos/localrepo` klonen:

```sh
emerge --ask dev-vcs/git
mkdir -p /var/db/repos
git clone https://github.com/dme86/localrepo.git /var/db/repos/localrepo
```

Dann Portage das Overlay bekannt machen:

```sh
mkdir -p /etc/portage/repos.conf
cat > /etc/portage/repos.conf/localrepo.conf <<'EOF'
[localrepo]
location = /var/db/repos/localrepo
sync-type = git
sync-uri = https://github.com/dme86/localrepo.git
auto-sync = yes
masters = gentoo
EOF
```

Wenn die Maschine per SSH auf GitHub zugreifen soll, kann stattdessen diese
`sync-uri` verwendet werden:

```ini
sync-uri = git@github.com:dme86/localrepo.git
```

Overlay synchronisieren:

```sh
emaint sync -r localrepo
```

Hack Nerd Font installieren:

```sh
emerge --ask media-fonts/hack-nerd-font
```

## Architektur

Gentoo verwendet fuer AArch64 den Keyword-Namen `arm64`. Das Paket ist deshalb
direkt fuer `arm64` keyworded.

Auf einem stabilen `amd64`-System ist das Paket aktuell nur testing keyworded.
Dort bei Bedarf freischalten:

```sh
mkdir -p /etc/portage/package.accept_keywords
echo 'media-fonts/hack-nerd-font ~amd64' > /etc/portage/package.accept_keywords/hack-nerd-font
```
