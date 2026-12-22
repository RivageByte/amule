# Embed the notices from the same authoritative files that packaging installs.
# Generate byte arrays rather than compiler- and encoding-dependent string
# literals. CMake alone is enough, including on hosts without Python.
set (_license "${CMAKE_CURRENT_SOURCE_DIR}/LICENSE.md")
set (_third_party "${CMAKE_CURRENT_SOURCE_DIR}/docs/THIRDPARTY.md")
set_property (DIRECTORY APPEND PROPERTY CMAKE_CONFIGURE_DEPENDS "${_license}" "${_third_party}")

function (amule_license_bytes input output)
	file (READ "${input}" hex HEX)
	# Keep generated source lines short: sixteen hex digits are eight bytes.
	string (REGEX REPLACE "(................)" "\\1\n" hex "${hex}")
	string (REGEX REPLACE "([0-9a-f][0-9a-f])" "0x\\1," bytes "${hex}")
	set (${output} "${bytes}" PARENT_SCOPE)
endfunction ()

amule_license_bytes ("${_license}" AMULE_LICENSE_BYTES)
amule_license_bytes ("${_third_party}" AMULE_THIRD_PARTY_BYTES)
configure_file ("${CMAKE_CURRENT_SOURCE_DIR}/cmake/EmbeddedLicenseTexts.h.in"
	"${CMAKE_CURRENT_BINARY_DIR}/EmbeddedLicenseTexts.h" @ONLY)
