pkg_name="libunistring"
pkg_origin="core"
pkg_version="1.5"
pkg_description="Library functions for manipulating Unicode strings"
pkg_upstream_url="https://www.gnu.org/software/libunistring/"
pkg_license=('GPL-3.0-or-later' 'LGPL-3.0-or-later')
pkg_maintainer="The Habitat Maintainers <humans@habitat.sh>"
pkg_source="https://ftp.gnu.org/gnu/libunistring/libunistring-${pkg_version}.tar.xz"
pkg_shasum="fe89007a8a414ae4790b816b86859e877d3ab135db3c37f06541ff7e85ac344b"
pkg_deps=(
	core/glibc
)
pkg_build_deps=(
	core/gcc
	core/build-tools-texinfo
	core/build-tools-perl
)
pkg_include_dirs=(include)
pkg_lib_dirs=(lib)

do_check() {
	make check
}
