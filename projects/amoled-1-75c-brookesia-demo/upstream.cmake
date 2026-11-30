include(FetchContent)
FetchContent_Declare(brookesia_demo
    URL https://codeload.github.com/waveshareteam/ESP32-S3-Touch-AMOLED-1.75C/tar.gz/9b295b183746e96dad519f47575b787a014b3fec
    URL_HASH SHA256=e8a625c744bb9fac49dcdc1e53fbdf9defa8abc478ea8853cc234b718a247491
    PATCH_COMMAND git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch"
    SOURCE_SUBDIR esphub-no-project)
FetchContent_MakeAvailable(brookesia_demo)

set(brookesia_example "${brookesia_demo_SOURCE_DIR}/examples/esp-idf/03_esp-brookesia")
list(APPEND EXTRA_COMPONENT_DIRS "${brookesia_example}/components")

if(EXISTS "${CMAKE_CURRENT_LIST_DIR}/dependencies.lock")
    configure_file("${CMAKE_CURRENT_LIST_DIR}/dependencies.lock"
        "${CMAKE_CURRENT_SOURCE_DIR}/dependencies.lock" COPYONLY)
endif()

function(eh_configure_upstream_targets)
    idf_component_get_property(main_library main COMPONENT_LIB)
    set(entry "${brookesia_example}/main/main.cpp")
    target_sources(${main_library} PRIVATE "${entry}")
    target_link_libraries(${main_library} PRIVATE idf::brookesia_core)
    set_source_files_properties("${entry}" TARGET_DIRECTORY ${main_library}
        PROPERTIES COMPILE_DEFINITIONS "app_main=waveshare_brookesia_main")
    target_compile_options(${main_library} PRIVATE -Wno-missing-field-initializers)
    # Keep the upstream LVGL compiler workaround.
    idf_component_get_property(lvgl_library lvgl__lvgl COMPONENT_LIB)
    target_compile_options(${lvgl_library} PUBLIC -Wno-attributes PRIVATE -Wno-error=cpp)
endfunction()
