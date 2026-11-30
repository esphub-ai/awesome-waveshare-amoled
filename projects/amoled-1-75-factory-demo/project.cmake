include(FetchContent)
FetchContent_Declare(waveshare_amoled_175
    URL https://codeload.github.com/waveshareteam/ESP32-S3-Touch-AMOLED-1.75/tar.gz/54816190c194c3a9cf612f85063899c89b18a776
    URL_HASH SHA256=fd649b2cc549d0799b0fc32ead55d4eee1a4660179fe495bf5efc33f41148c19
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    PATCH_COMMAND git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch"
)
FetchContent_MakeAvailable(waveshare_amoled_175)

# The component manager stores absolute paths for the upstream local overrides.
configure_file("${CMAKE_CURRENT_LIST_DIR}/dependencies.lock.in"
    "${CMAKE_SOURCE_DIR}/dependencies.lock" @ONLY)

set(factory_dir "${waveshare_amoled_175_SOURCE_DIR}/firmware/brookesia")
set(example_components "${waveshare_amoled_175_SOURCE_DIR}/examples/esp-idf/03_esp-brookesia/components")
# Give the upstream application component a distinct ESP-IDF component name.
set(factory_component "${CMAKE_BINARY_DIR}/brookesia_factory")
if(NOT EXISTS "${factory_component}")
    file(CREATE_LINK "${factory_dir}/main" "${factory_component}" SYMBOLIC)
endif()
list(APPEND EXTRA_COMPONENT_DIRS
    "${factory_component}"
    "${factory_dir}/components"
    "${example_components}/brookesia_core"
    "${example_components}/brookesia_app_squareline_demo"
)

function(eh_configure_upstream_targets)
    if(TARGET __idf_espressif__mcp-c-sdk AND CMAKE_C_COMPILER_ID STREQUAL "GNU")
        target_compile_options(__idf_espressif__mcp-c-sdk PRIVATE -Wno-error=stringop-truncation)
    endif()
endfunction()

# The IDF project creates managed component targets after this hook runs.
cmake_language(DEFER CALL eh_configure_upstream_targets)
