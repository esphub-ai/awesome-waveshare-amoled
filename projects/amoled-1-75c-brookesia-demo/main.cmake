set(entry "${brookesia_example}/main/main.cpp")
target_sources(${COMPONENT_LIB} PRIVATE "${entry}")
target_link_libraries(${COMPONENT_LIB} PRIVATE idf::brookesia_core)
set_source_files_properties("${entry}"
    PROPERTIES COMPILE_DEFINITIONS "app_main=waveshare_brookesia_main")
target_compile_options(${COMPONENT_LIB} PRIVATE -Wno-missing-field-initializers)
# Keep the upstream LVGL compiler workaround.
idf_component_get_property(lvgl_library lvgl__lvgl COMPONENT_LIB)
target_compile_options(${lvgl_library} PUBLIC -Wno-attributes PRIVATE -Wno-error=cpp)
