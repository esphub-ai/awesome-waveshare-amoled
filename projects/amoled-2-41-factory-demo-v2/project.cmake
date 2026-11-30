include(FetchContent)
FetchContent_Declare(waveshare_factory
    URL https://codeload.github.com/waveshareteam/ESP32-S3-Touch-AMOLED-2.41/tar.gz/98d8d3aa6f1dbba71cb7845990a64e7ddf511ff6
    URL_HASH SHA256=eb974b45f33d3d001b9424509889b2df19763c2f041e1e431a528e882199af3c
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    PATCH_COMMAND git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch")
FetchContent_GetProperties(waveshare_factory)
if(NOT waveshare_factory_POPULATED)
    FetchContent_Populate(waveshare_factory)
endif()
set(factory "${waveshare_factory_SOURCE_DIR}/examples/factory")
list(APPEND EXTRA_COMPONENT_DIRS
    "${factory}/components/adc_bsp"
    "${factory}/components/ble_scan_bsp"
    "${factory}/components/button_bsp"
    "${factory}/components/gpio_bsp"
    "${factory}/components/i2c_bsp"
    "${factory}/components/lvgl"
    "${factory}/components/pcf85063"
    "${factory}/components/qmi8658c"
    "${factory}/components/sd_card_bsp"
    "${factory}/components/ui_bsp"
    "${factory}/components/user_app")
