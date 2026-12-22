# Disable shellcheck that would require quotes around pkg_name
# shellcheck disable=SC2209
pkg_name="patch"
pkg_origin="core"
pkg_version="2.8.1"
pkg_maintainer="The Habitat Maintainers <humans@habitat.sh>"
pkg_description="\
Patch takes a patch file containing a difference listing produced by the diff \
program and applies those differences to one or more original files, producing \
patched versions.\
"
pkg_upstream_url="https://www.gnu.org/software/patch/"
pkg_license=('GPL-3.0-or-later')
pkg_source="http://ftp.gnu.org/gnu/$pkg_name/${pkg_name}-${pkg_version}.tar.xz"
pkg_shasum="3240c7959c5347c8ed347e3c4201c0337bf4240d5cf09d68889e58eeaba30e17"
pkg_deps=(
	core/glibc
	core/attr
)
pkg_build_deps=(
	core/gcc
)
pkg_bin_dirs=(bin)

do_check() {
	make check
}

do_install() {
	do_default_install

	# copy license files to package
	install -v -Dm644 ${CACHE_PATH}/COPYING ${pkg_prefix}
}
