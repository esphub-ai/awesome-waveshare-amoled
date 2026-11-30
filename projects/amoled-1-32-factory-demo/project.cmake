include(FetchContent)
FetchContent_Declare(waveshare_factory_132
    URL https://codeload.github.com/waveshareteam/ESP32-S3-Touch-AMOLED-1.32/tar.gz/6a61e11d24bfab5686181e34ca7dee3e55e774d2
    URL_HASH SHA256=43e4286ccf5969059341a7efa859cb857b4c60717f8fdd7edb5ee64ece8c8795
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    PATCH_COMMAND git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch"
        COMMAND python3 "${CMAKE_CURRENT_LIST_DIR}/pack_rgb_images.py"
            "Example/ESP-IDF/08_FactoryProgram/components/ui_bsp/generated/images")
FetchContent_GetProperties(waveshare_factory_132)
if(NOT waveshare_factory_132_POPULATED)
    FetchContent_Populate(waveshare_factory_132)
endif()

set(factory "${waveshare_factory_132_SOURCE_DIR}/Example/ESP-IDF/08_FactoryProgram")
list(APPEND EXTRA_COMPONENT_DIRS "${factory}/components")
