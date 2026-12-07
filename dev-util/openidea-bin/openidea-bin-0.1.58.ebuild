# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit unpacker xdg

DESCRIPTION="OpenIDEA - The IDE you know, rebuilt in Rust (binary release)"
HOMEPAGE="https://github.com/l0ng-ai/openidea"

URL_PREFIX="https://github.com/l0ng-ai/openidea/releases/download/v${PV}/OpenIDEA_${PV}_"
SRC_URI="
	amd64? ( ${URL_PREFIX}amd64.deb -> ${P}_amd64.deb )
	arm64? ( ${URL_PREFIX}arm64.deb -> ${P}_arm64.deb )
"

S="${WORKDIR}"

LICENSE="Apache-2.0" # Verify against upstream repo (was set to GPL-3)
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE=""

RESTRICT="strip"
QA_PREBUILT="
	usr/bin/openidea
	usr/lib*/OpenIDEA/*
"

RDEPEND="
	sys-libs/glibc
	dev-libs/glib:2
	sys-apps/dbus
	x11-libs/cairo
	x11-libs/gdk-pixbuf:2
	x11-libs/gtk+:3
	dev-libs/libayatana-appindicator
	net-libs/libsoup:3.0
	net-libs/webkit-gtk:4.1[gstreamer]
	media-libs/gstreamer:1.0
	media-libs/gst-plugins-base:1.0
"
DEPEND="${RDEPEND}"

src_unpack() {
	unpacker_src_unpack
}

src_install() {
	cp -av usr "${ED}/" || die
}