pkg_name="iana-etc"
pkg_origin="core"
pkg_version="20261218"
pkg_maintainer="The Habitat Maintainers <humans@habitat.sh>"
pkg_description="\
The iana-etc package provides the Unix/Linux /etc/services and /etc/protocols \
files.\
"
pkg_upstream_url="http://sethwklein.net/iana-etc"
pkg_license=('MIT')
pkg_source="https://github.com/Mic92/${pkg_name}/releases/download/${pkg_version}/${pkg_name}-${pkg_version}.tar.gz"
pkg_shasum="2d35a6d23944366274dab9658cd9486c5e4cd1efe1fe812e5bebbea7eeabdfa5"
pkg_deps=()

do_prepare() {
	set_runtime_env "HAB_ETC_SERVICES" "${pkg_prefix}/etc/services"
	set_runtime_env "HAB_ETC_PROTOCOLS" "${pkg_prefix}/etc/protocols"
}

do_build() {
	return 0
}

do_install() {
	mkdir -v "${pkg_prefix}"/etc
	cp services protocols "${pkg_prefix}"/etc

	# source tarball does not have license files
}
