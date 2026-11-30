include(FetchContent)
FetchContent_Declare(brookesia_demo
    URL https://codeload.github.com/waveshareteam/ESP32-S3-Touch-AMOLED-2.16/tar.gz/e8e5d132978b768cce18901602b89fdb318ad41a
    URL_HASH SHA256=1c15caea6ea90a2d582d2845f077476b8e9a88918db16ea91ae639c1a8d47c76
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
endfunction()
