# Copyright 2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit autotools

DESCRIPTION="Simple and lightweight GTK calendar"
HOMEPAGE="https://dmedvinsky.github.io/gsimplecal/"
SRC_URI="https://github.com/dmedvinsky/${PN}/archive/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~x86"

# Arch 'depends'
RDEPEND="x11-libs/gtk+:3"
DEPEND="${RDEPEND}"

# Build dependencies (likely needed to find gtk3)
BDEPEND="virtual/pkgconfig"

src_prepare() {
    default
    # Arch runs ./autogen.sh; in Gentoo we use the standard eautoreconf
    # to generate the configure script from the GitHub snapshot.
    eautoreconf
}

# src_configure is handled automatically by EAPI 8 (runs econf)
# src_compile is handled automatically by EAPI 8 (runs emake)

src_install() {
    default
    # Install the license manually to match the Arch build's intent
    dodoc COPYING
}