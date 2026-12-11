# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit optfeature unpacker xdg

MY_PN="limusic"

DESCRIPTION="Desktop YouTube Music client with libmpv playback and a Tauri/WebKitGTK UI (binary)"
HOMEPAGE="https://github.com/SimoHypers/limusic"
SRC_URI="
	amd64? ( https://github.com/SimoHypers/limusic/releases/download/v${PV}/${MY_PN}_${PV}_amd64.deb )
"
S="${WORKDIR}"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="-* ~amd64"
RESTRICT="strip"

# The upstream .deb needs glibc >= 2.39 (Debian trixie / Ubuntu 24.04 baseline).
RDEPEND="
	dev-libs/glib:2
	dev-libs/libayatana-appindicator
	|| ( dev-libs/openssl:0/3 dev-libs/openssl-compat:3 )
	media-video/mpv[libmpv]
	net-libs/libsoup:3.0
	net-libs/webkit-gtk:4.1
	sys-apps/dbus
	sys-apps/xdg-desktop-portal
	x11-libs/cairo
	x11-libs/gdk-pixbuf:2
	x11-libs/gtk+:3
	x11-misc/xdg-utils
"
BDEPEND="$(unpacker_src_uri_depends)"

QA_PREBUILT="*"

src_unpack() {
	:
}

src_install() {
	# Unpack the .deb straight into the image. The binary is self-contained
	# apart from the system libraries listed in RDEPEND.
	cd "${ED}" || die
	unpacker
}

pkg_postinst() {
	xdg_pkg_postinst

	optfeature "file dialogs (XDG desktop portal backend)" \
		sys-apps/xdg-desktop-portal-gtk sys-apps/xdg-desktop-portal-gnome \
		kde-plasma/xdg-desktop-portal-kde gui-libs/xdg-desktop-portal-wlr

	elog "The built-in updater is not available for this package."
	elog "Update through your package manager instead."
}
