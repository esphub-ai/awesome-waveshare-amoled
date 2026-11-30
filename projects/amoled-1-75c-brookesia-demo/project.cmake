include(FetchContent)
FetchContent_Declare(brookesia_demo
    URL https://codeload.github.com/waveshareteam/ESP32-S3-Touch-AMOLED-1.75C/tar.gz/9b295b183746e96dad519f47575b787a014b3fec
    URL_HASH SHA256=e8a625c744bb9fac49dcdc1e53fbdf9defa8abc478ea8853cc234b718a247491
    PATCH_COMMAND git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch"
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE)
FetchContent_GetProperties(brookesia_demo)
if(NOT brookesia_demo_POPULATED)
    FetchContent_Populate(brookesia_demo)
endif()

set(brookesia_example "${brookesia_demo_SOURCE_DIR}/examples/esp-idf/03_esp-brookesia")
list(APPEND EXTRA_COMPONENT_DIRS "${brookesia_example}/components")

if(EXISTS "${CMAKE_CURRENT_LIST_DIR}/dependencies.lock")
    configure_file("${CMAKE_CURRENT_LIST_DIR}/dependencies.lock"
        "${CMAKE_CURRENT_SOURCE_DIR}/dependencies.lock" COPYONLY)
endif()
