# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit unpacker xdg

DESCRIPTION="An open-source IDE inspired by IntelliJ IDEA"
HOMEPAGE="https://github.com/l0ng-ai/openidea"
SRC_URI="https://github.com/l0ng-ai/openidea/releases/download/v${PV}/OpenIDEA_${PV}_amd64.deb -> ${P}.deb"

S="${WORKDIR}"

LICENSE="MIT" # Adjust if upstream uses a different license
SLOT="0"
KEYWORDS="~amd64"
IUSE=""

RESTRICT="strip"
QA_PREBUILT="
	usr/bin/openidea
	usr/lib*/OpenIDEA/*
"

RDEPEND="
	sys-libs/glibc
	x11-libs/gtk+:3
	net-libs/webkit-gtk:4.1[gstreamer]
	media-libs/gstreamer:1.0
	media-libs/gst-plugins-base:1.0
"
DEPEND="${RDEPEND}"

src_unpack() {
	unpack_deb "${A}"
}

src_install() {
	# Copy the extracted usr directory (bin, share, lib) directly into ${ED}/usr
	cp -av usr "${ED}/" || die
}