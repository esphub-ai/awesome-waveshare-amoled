include(FetchContent)
FetchContent_Declare(waveshare_factory
    URL https://codeload.github.com/waveshareteam/ESP32-S3-Touch-AMOLED-1.43/tar.gz/39154b69667ae35597c326768c9811de727f7e3f
    URL_HASH SHA256=9d7a0af180b172ee7b6ec07054d4057e9db7bea782298c4c7464726adc9baee8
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
    "${factory}/components/lvgl"
    "${factory}/components/pcf85063"
    "${factory}/components/qmi8658c"
    "${factory}/components/read_lcd_id_bsp"
    "${factory}/components/sd_card_bsp"
    "${factory}/components/touch_bsp"
    "${factory}/components/ui_bsp"
    "${factory}/components/user_app")
