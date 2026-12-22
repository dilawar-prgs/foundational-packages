program="autoconf"
pkg_name="autoconf"
pkg_origin="core"
pkg_version="2.73"
pkg_maintainer="The Habitat Maintainers <humans@habitat.sh>"
pkg_description="\
Autoconf is an extensible package of M4 macros that produce shell scripts to \
automatically configure software source code packages.\
"
pkg_upstream_url="https://www.gnu.org/software/autoconf/autoconf.html"
pkg_license=('GPL-3.0-or-later WITH Autoconf-exception-3.0')
pkg_source="http://ftp.gnu.org/gnu/${pkg_name}/${pkg_name}-${pkg_version}.tar.xz"
pkg_shasum="9fd672b1c8425fac2fa67fa0477b990987268b90ff36d5f016dae57be0d6b52e"

pkg_deps=(
	core/m4
	core/perl
)
pkg_build_deps=(
	core/gcc
	core/zlib
	core/libtool
)

pkg_bin_dirs=(bin)

do_check() {
	# Some of the packages are included to enable test cases:
	# * core/zlib
	# * core/libtool
	# Create a link to echo in coreutils to be used by the pcre2 test case
	ln -sv "$(pkg_path_for coreutils)"/bin/echo /bin/echo

	TESTSUITEFLAGS="-j$(nproc)" make check
}
