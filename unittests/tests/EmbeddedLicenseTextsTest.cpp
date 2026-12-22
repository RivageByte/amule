// SPDX-License-Identifier: GPL-2.0-or-later
#include "EmbeddedLicenseTexts.h"

#include <fstream>
#include <iostream>
#include <iterator>
#include <string>

namespace
{
template <size_t N> bool Matches(const char *path, const unsigned char (&bytes)[N])
{
	std::ifstream input(path, std::ios::binary);
	if (!input) {
		std::cerr << "Could not open " << path << '\n';
		return false;
	}
	const std::string source((std::istreambuf_iterator<char>(input)), std::istreambuf_iterator<char>());
	if (source != std::string(reinterpret_cast<const char *>(bytes), N)) {
		std::cerr << "Embedded text differs from " << path << '\n';
		return false;
	}
	return true;
}
} // namespace

int main(int argc, char **argv)
{
	return argc == 3 && Matches(argv[1], amule::licenses::amuleLicense) &&
			       Matches(argv[2], amule::licenses::thirdParty)
		       ? 0
		       : 1;
}
