include(FetchContent)
FetchContent_Declare(spec_analyzer
    URL https://codeload.github.com/waveshareteam/ESP32-S3-Touch-AMOLED-1.75C/tar.gz/c2f5ee1bc721417e126f26630eef7ad45d19d56c
    URL_HASH SHA256=8210f5483b5b807fe742b9561f72e93ad03da7766a739a71c362c682aef66d65
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE)
FetchContent_GetProperties(spec_analyzer)
if(NOT spec_analyzer_POPULATED)
    FetchContent_Populate(spec_analyzer)
endif()

set(spec_analyzer_example "${spec_analyzer_SOURCE_DIR}/examples/esp-idf/05_Spec_Analyzer")
list(APPEND EXTRA_COMPONENT_DIRS "${spec_analyzer_example}/components/bsp_extra")

if(EXISTS "${CMAKE_CURRENT_LIST_DIR}/dependencies.lock")
    configure_file("${CMAKE_CURRENT_LIST_DIR}/dependencies.lock"
        "${CMAKE_CURRENT_SOURCE_DIR}/dependencies.lock" COPYONLY)
endif()
