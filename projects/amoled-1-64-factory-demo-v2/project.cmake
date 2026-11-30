include(FetchContent)
FetchContent_Declare(waveshare_164_factory
    URL https://codeload.github.com/waveshareteam/ESP32-S3-Touch-AMOLED-1.64-v2/tar.gz/21b952243d306692774f3b5bfeb3eb5cff10f851
    URL_HASH SHA256=6acf0704a0cab12faad8ab91254692ac00275f121f7c4ab3879db10e6d4c2652
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    PATCH_COMMAND git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch")
FetchContent_GetProperties(waveshare_164_factory)
if(NOT waveshare_164_factory_POPULATED)
    FetchContent_Populate(waveshare_164_factory)
endif()

set(waveshare_164_factory_dir "${waveshare_164_factory_SOURCE_DIR}/ESP-IDF/07_FactoryProgram")
foreach(component adc_bsp ble_scan_bsp esp_touch i2c_bsp lvgl qmi8658c sd_card_bsp ui_bsp user_app)
    list(APPEND EXTRA_COMPONENT_DIRS "${waveshare_164_factory_dir}/components/${component}")
endforeach()

list(APPEND EH_PROJECT_PRIV_REQUIRES lvgl i2c_bsp esp_touch user_app)
