# localrepo

Kleines Gentoo-Overlay fuer lokale Pakete. Aktuell enthaelt es nur:

- `app-editors/lazygit`
- `app-containers/k3d`
- `media-fonts/hack-nerd-font`

Die Ebuilds installieren lazygit, k3d und Hack Nerd Font aus den offiziellen
Upstream-Releases.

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
priority = 50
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

LazyGit installieren:

```sh
emerge --ask app-editors/lazygit
```

k3d installieren:

```sh
emerge --ask app-containers/k3d
```

k3d benoetigt zur Laufzeit einen laufenden Docker-Daemon. Falls Docker noch
nicht installiert ist:

```sh
emerge --ask app-containers/docker
```

## Architektur

Gentoo verwendet fuer AArch64 den Keyword-Namen `arm64`, nicht `aarch64` oder
`aarm64`.

`media-fonts/hack-nerd-font` ist direkt fuer `arm64` keyworded.
`app-containers/k3d` liegt in diesem Overlay als `5.9.0-r1` und ist als
`~arm64` keyworded, weil das Paket in `::gentoo` derzeit auch nur testing fuer
`~amd64` ist.
`app-editors/lazygit` ist ein lokales Binary-Paket und ist ebenfalls nur fuer
`~arm64` keyworded.

Auf einem stabilen `arm64`-System k3d bei Bedarf freischalten:

```sh
mkdir -p /etc/portage/package.accept_keywords
cat > /etc/portage/package.accept_keywords/localrepo <<'EOF'
app-containers/k3d ~arm64
app-editors/lazygit ~arm64
EOF
```

Auf einem stabilen `amd64`-System sind nur `app-containers/k3d` und
`media-fonts/hack-nerd-font` keyworded. Dort bei Bedarf freischalten:

```sh
mkdir -p /etc/portage/package.accept_keywords
cat > /etc/portage/package.accept_keywords/localrepo <<'EOF'
app-containers/k3d ~amd64
media-fonts/hack-nerd-font ~amd64
EOF
```
