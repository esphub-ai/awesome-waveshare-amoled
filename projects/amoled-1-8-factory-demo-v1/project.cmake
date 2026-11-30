set(WAVESHARE_PROFILE original)

include(FetchContent)
FetchContent_Declare(waveshare
    URL https://codeload.github.com/waveshareteam/ESP32-S3-Touch-AMOLED-1.8/tar.gz/01fd3200370a4417b257e8a4c185a04ef931342a
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    URL_HASH SHA256=5a5c801f0c8e384ad4f457a81c97c584901c1544c20273766c1556497756a39a
    PATCH_COMMAND git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch")
FetchContent_GetProperties(waveshare)
if(NOT waveshare_POPULATED)
    FetchContent_Populate(waveshare)
endif()
set(WAVESHARE_ROOT "${waveshare_SOURCE_DIR}/firmware/brookesia")
list(APPEND EXTRA_COMPONENT_DIRS "${WAVESHARE_ROOT}/components")
set(EH_WRAPPER "${EH_PROJECT_DIR}/main.cpp")
# The build script supplies the EspHub partition table in the generated defaults.
set(SDKCONFIG_DEFAULTS "${WAVESHARE_ROOT}/sdkconfig.defaults;${CMAKE_CURRENT_SOURCE_DIR}/sdkconfig.defaults")
file(CONFIGURE OUTPUT "${CMAKE_CURRENT_SOURCE_DIR}/main/CMakeLists.txt"
    CONTENT [=[include("@WAVESHARE_ROOT@/@WAVESHARE_PROFILE@/main/CMakeLists.txt")
]=] @ONLY)

function(eh_configure_upstream_targets)
    if(TARGET __idf_espressif__mcp-c-sdk AND CMAKE_C_COMPILER_ID STREQUAL "GNU")
        target_compile_options(__idf_espressif__mcp-c-sdk PRIVATE -Wno-error=stringop-truncation)
    endif()
endfunction()

cmake_language(DEFER CALL eh_configure_upstream_targets)
