include(FetchContent)
FetchContent_Declare(waveshare_factory
    URL https://codeload.github.com/waveshareteam/ESP32-S3-AMOLED-1.91/tar.gz/e134d3055101d2751e93124417e132e0c01af8a3
    URL_HASH SHA256=d9d8fd41711cdae11968e7aa607567cbcdcf3bcf18caed92cfedf0423c1ee419
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    PATCH_COMMAND git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch")
FetchContent_GetProperties(waveshare_factory)
if(NOT waveshare_factory_POPULATED)
    FetchContent_Populate(waveshare_factory)
endif()
set(factory "${waveshare_factory_SOURCE_DIR}/02_Example/ESP-IDF/07_FactoryProgram")
list(APPEND EXTRA_COMPONENT_DIRS
    "${factory}/components/adc_bsp"
    "${factory}/components/esp_lcd_sh8601"
    "${factory}/components/i2c_bsp"
    "${factory}/components/lvgl"
    "${factory}/components/qmi8658c"
    "${factory}/components/sd_card_bsp"
    "${factory}/components/ui_bsp"
    "${factory}/components/user_bsp")
