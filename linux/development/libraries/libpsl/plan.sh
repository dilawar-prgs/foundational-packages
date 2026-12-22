pkg_name="libpsl"
pkg_version="0.23.3"
pkg_maintainer="The Habitat Maintainers <humans@habitat.sh>"
pkg_description="The libpsl package provides a library for accessing and resolving information from the Public Suffix List (PSL). \
The PSL is a set of domain names beyond the standard suffixes, such as .com. "
pkg_upstream_url="http://xmlsoft.org/"
pkg_origin="core"
# https://github.com/rockdaboot/libpsl/tree/libpsl-0.21.0#license
pkg_license=('MIT' 'BSD-3-Clause')
pkg_maintainer="The Habitat Maintainers <humans@habitat.sh>"
pkg_source="https://github.com/rockdaboot/libpsl/releases/download/${pkg_version}/libpsl-${pkg_version}.tar.gz"
pkg_shasum="93941f85a1e7bd593fa94f299233cb5dfc91cd144fd9a78a6ceb75001c5b03be"
# We build libpsl against libidn2 instead of libicu as libidn2 is a lot
# smaller than libicu: https://bugs.archlinux.org/task/52690
pkg_deps=(
	core/glibc
	core/libidn2
	core/libunistring
)
pkg_build_deps=(
	core/gettext
	core/gcc
	core/pkg-config
	core/build-tools-python
)
pkg_lib_dirs=(lib)
pkg_include_dirs=(include)
pkg_bin_dirs=(bin)
pkg_pconfig_dirs=(lib/pkgconfig)

do_build() {
	./configure \
		--prefix="$pkg_prefix"
	make
}

do_check() {
	make check
}
