# Copyright 2024 Redcore Linux Project
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="IPTV viewer with Sopcast and Acestream handling capabilities."
HOMEPAGE="http://tv-lite.com"
SRC_URI="https://gitlab.com/cburneci/${PN}/-/archive/${PV}/${P}.tar.gz"

LICENSE="GPLv2"
SLOT="0"
KEYWORDS="~amd64"

IUSE="sopcast +vlc vlc4"
REQUIRED_USE="^^ ( vlc vlc4 )"

DEPEND="
	dev-libs/rapidjson
	"
RDEPEND="${DEPEND}
	dev-db/sqlite
	vlc? ( =media-video/vlc-3*:= )
	vlc4? ( =media-video/vlc-4*:= )
	net-misc/curl
	net-misc/yt-dlp
	sys-apps/util-linux
	x11-libs/wxGTK:3.2-gtk3
	sopcast? ( media-tv/sopcast )
	"
BDEPEND="${DEPEND}"

S="${WORKDIR}/${P}/src"

PATCHES=(
	"${FILESDIR}/tv-lite_force_vlc_ver.patch"
	"${FILESDIR}/tv-lite_force_vlc_ver_fix.patch"
)

src_configure() {
	local mycmakeargs=(
		-DWX_CONFIG=wx-config
		-DFORCE_VLC_VERSION=$(usex vlc 3 4)
	)
	cmake_src_configure
}
