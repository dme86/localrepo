# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit font

DESCRIPTION="Hack font patched with Nerd Fonts glyphs"
HOMEPAGE="https://www.nerdfonts.com/ https://github.com/ryanoasis/nerd-fonts"
SRC_URI="https://github.com/ryanoasis/nerd-fonts/releases/download/v${PV}/Hack.tar.xz -> ${P}.tar.xz"

S="${WORKDIR}"

LICENSE="BitstreamVera MIT"
SLOT="0"
KEYWORDS="~amd64 arm64"

FONT_S="${S}"
FONT_SUFFIX="ttf"

src_install() {
	font_src_install
	dodoc README.md LICENSE.md
}
