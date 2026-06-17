# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Simple terminal UI for git commands"
HOMEPAGE="https://github.com/jesseduffield/lazygit"
SRC_URI="https://github.com/jesseduffield/lazygit/releases/download/v${PV}/lazygit_${PV}_linux_arm64.tar.gz -> ${P}-linux-arm64.tar.gz"

S="${WORKDIR}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~arm64"

QA_PREBUILT="usr/bin/lazygit"
RESTRICT="strip"

src_install() {
	dobin lazygit
	dodoc README.md LICENSE
}
