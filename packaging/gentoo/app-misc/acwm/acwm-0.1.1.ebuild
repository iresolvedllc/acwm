# Copyright 2026 acwm contributors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Practical and powerful Wayland compositor"
HOMEPAGE="https://github.com/iresolvedllc/acwm"
SRC_URI="https://github.com/iresolvedllc/acwm/releases/download/v${PV}/acwm-${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="GPL-3.0-or-later"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
# X gates Xwayland support; systemd gates the SNI tray + screenshot portal
# (both are libsystemd-backed). elogind users: leave systemd off, the
# compositor core does not require it.
IUSE="X systemd"

RDEPEND="
	dev-libs/cjson
	dev-libs/pcre2
	gui-libs/scenefx
	gui-libs/wlroots:0.20
	media-libs/libglvnd
	media-libs/mesa
	x11-libs/cairo
	x11-libs/gdk-pixbuf
	x11-libs/libdrm
	x11-libs/libinput
	x11-libs/libxkbcommon
	x11-libs/pango
	x11-libs/pixman
	X? (
		x11-libs/libxcb
		x11-libs/xcb-util-wm
		x11-base/xwayland
	)
	systemd? ( sys-apps/systemd )
"
DEPEND="${RDEPEND}
	dev-libs/wayland
	dev-libs/wayland-protocols
"
# Zig 0.17.1 exactly. The toolchain does not enforce minimum_zig_version
# in build.zig.zon, and 0.17.0 miscompiles release builds.
BDEPEND="
	dev-lang/zig
	virtual/pkgconfig
"

src_compile() {
	local zig_version
	zig_version="$(zig version)" || die "zig version failed"
	if [[ "${zig_version}" != "0.17.1" ]]; then
		die "acwm requires Zig 0.17.1 (found ${zig_version})"
	fi
	zig build \
		-Doptimize=ReleaseFast \
		-Dversion=${PV} \
		-Dsysconfdir=/etc \
		-Dxwayland=$(usex X true false) \
		-Dtray=$(usex systemd true false) \
		--prefix "${T}/stage" || die "zig build failed"
}

src_install() {
	dodir /usr/bin /usr/share /usr/lib /etc
	cp -a "${T}/stage/bin/." "${D}/usr/bin/" || die
	cp -a "${T}/stage/share/." "${D}/usr/share/" || die
	cp -a "${T}/stage/lib/." "${D}/usr/lib/" || die
	cp -a "${T}/stage/etc/." "${D}/etc/" || die
	dodoc "${S}/LICENSE"
}

QA_FLAGS_IGNORED="usr/bin/acwm.*"
