# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit optfeature unpacker xdg

MY_PN="OpenIDEA"

DESCRIPTION="IntelliJ IDEA-style IDE in Rust with a Tauri/WebKitGTK frontend (binary)"
HOMEPAGE="https://github.com/l0ng-ai/openidea"
SRC_URI="
	amd64? ( https://github.com/l0ng-ai/openidea/releases/download/v${PV}/${MY_PN}_${PV}_amd64.deb )
	arm64? ( https://github.com/l0ng-ai/openidea/releases/download/v${PV}/${MY_PN}_${PV}_arm64.deb )
"
S="${WORKDIR}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="strip"

RDEPEND="
	dev-libs/glib:2
	dev-libs/wayland
	media-libs/gstreamer:1.0
	net-libs/libsoup:3.0
	net-libs/webkit-gtk:4.1[gstreamer]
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
	# Unpack the .deb straight into the image. The GStreamer plugin lands in
	# /usr/lib/OpenIDEA, which Tauri resolves relative to the executable
	# (<exe dir>/../lib/<productName>), so it must not move to $(get_libdir).
	cd "${ED}" || die
	unpacker
}

pkg_postinst() {
	xdg_pkg_postinst

	optfeature "file dialogs (XDG desktop portal backend)" \
		sys-apps/xdg-desktop-portal-gtk sys-apps/xdg-desktop-portal-gnome \
		kde-plasma/xdg-desktop-portal-kde gui-libs/xdg-desktop-portal-wlr

	elog "The built-in updater tries to install a .deb via pkexec and does not"
	elog "work on Gentoo. Update through your package manager instead."
}
