include(FetchContent)
FetchContent_Declare(immersive_block
    URL https://codeload.github.com/waveshareteam/ESP32-S3-Touch-AMOLED-1.75C/tar.gz/c2f5ee1bc721417e126f26630eef7ad45d19d56c
    URL_HASH SHA256=8210f5483b5b807fe742b9561f72e93ad03da7766a739a71c362c682aef66d65
    PATCH_COMMAND git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch"
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE)
FetchContent_GetProperties(immersive_block)
if(NOT immersive_block_POPULATED)
    FetchContent_Populate(immersive_block)
endif()

set(immersive_block_example "${immersive_block_SOURCE_DIR}/examples/esp-idf/04_Immersive_block")

if(EXISTS "${CMAKE_CURRENT_LIST_DIR}/dependencies.lock")
    configure_file("${CMAKE_CURRENT_LIST_DIR}/dependencies.lock"
        "${CMAKE_CURRENT_SOURCE_DIR}/dependencies.lock" COPYONLY)
endif()
