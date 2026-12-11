set(REF "d61f0e926c32bb155b0172d5dc87665cafa72a04")

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO nabto/nabto-common
    REF ${REF}
    SHA512 f22886c67004d280e6a2e842fce1209b2e9862164168a4c6901d00a76a0ddedebd407a9e4db87908c6c3dd805d53a910c78f0bcd131c6e1add024ac7e9a103e4
    HEAD_REF "master"
)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
     -DNABTO_COMMON_VERSION=0.0.0+${REF}
)

vcpkg_cmake_install()

vcpkg_copy_pdbs()

vcpkg_cmake_config_fixup(PACKAGE_NAME NabtoCommon CONFIG_PATH lib/cmake/NabtoCommon)

#vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSING.md")
