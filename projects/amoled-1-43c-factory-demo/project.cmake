include(FetchContent)

FetchContent_Declare(waveshare_amoled_143c
    URL https://codeload.github.com/waveshareteam/ESP32-S3-Touch-AMOLED-1.43C/tar.gz/8cea11ddae6167dd591d1f5465fd7b615080360f
    URL_HASH SHA256=389c84b2171c5e2f0f5019ab078ff68be97fd18c419cb245be213cbee86fc27f
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    PATCH_COMMAND git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch"
    COMMAND python3 "${CMAKE_CURRENT_LIST_DIR}/compress.py"
        examples/factory/components/Weather/assets/weather_icons.c
        examples/factory/components/Weather/assets/weather_icons.c
    COMMAND python3 "${CMAKE_CURRENT_LIST_DIR}/compress.py"
        examples/factory/components/Weather/assets/img_app_weather.c
        examples/factory/components/Weather/assets/img_app_weather.c
)
FetchContent_MakeAvailable(waveshare_amoled_143c)

configure_file("${CMAKE_CURRENT_LIST_DIR}/dependencies.lock.in"
    "${CMAKE_SOURCE_DIR}/dependencies.lock" @ONLY)

set(factory_dir "${waveshare_amoled_143c_SOURCE_DIR}/examples/factory")
set(factory_component "${CMAKE_BINARY_DIR}/waveshare_factory_143c")
if(NOT EXISTS "${factory_component}")
    file(CREATE_LINK "${factory_dir}/main" "${factory_component}" SYMBOLIC)
endif()
list(APPEND EXTRA_COMPONENT_DIRS "${factory_component}" "${factory_dir}/components")

function(configure_waveshare_factory_143c_font)
    # Apply the upstream factory's font selection.
    idf_component_get_property(font_lib 78__xiaozhi-fonts COMPONENT_LIB)
    idf_component_get_property(font_dir 78__xiaozhi-fonts COMPONENT_DIR)
    set_property(TARGET ${font_lib} PROPERTY SOURCES "${font_dir}/src/font_puhui_16_4.c")
endfunction()

cmake_language(DEFER CALL configure_waveshare_factory_143c_font)
