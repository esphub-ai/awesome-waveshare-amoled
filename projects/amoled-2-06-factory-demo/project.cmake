include(FetchContent)
FetchContent_Declare(waveshare_amoled_2_06
    URL https://codeload.github.com/waveshareteam/ESP32-S3-Touch-AMOLED-2.06/tar.gz/3de8684cc3b27a8b6aa920157ecf399287528181
    URL_HASH SHA256=02537be967d6106b0eee8d8950c8d42121384c604e56a82233d7ba4a1d1d2a08
    PATCH_COMMAND git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch")
FetchContent_MakeAvailable(waveshare_amoled_2_06)
set(factory "${waveshare_amoled_2_06_SOURCE_DIR}/examples/factory")
# Include the full upstream component set and let its main component take
# precedence over the shared template's main component.
list(APPEND EXTRA_COMPONENT_DIRS "${factory}/components" "${factory}/main")
configure_file("${EH_PROJECT_DIR}/dependencies.lock.in"
    "${CMAKE_SOURCE_DIR}/dependencies.lock" @ONLY)

function(eh_configure_upstream_targets)
    idf_component_get_property(factory_main main COMPONENT_LIB)
    target_sources(${factory_main} PRIVATE "${EH_PROJECT_DIR}/main.cpp")
    include("${factory}/patches/esp-audio-player/override.cmake")
    if(TARGET __idf_espressif__mcp-c-sdk AND CMAKE_C_COMPILER_ID STREQUAL "GNU")
        target_compile_options(__idf_espressif__mcp-c-sdk PRIVATE -Wno-error=stringop-truncation)
    endif()
endfunction()

# IDF creates the app and managed component targets after this hook runs.
cmake_language(DEFER CALL eh_configure_upstream_targets)
