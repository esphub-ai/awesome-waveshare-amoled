set(entry "${immersive_block_example}/main/main.c")
target_sources(${COMPONENT_LIB} PRIVATE "${entry}")
target_link_libraries(${COMPONENT_LIB} PRIVATE
    idf::waveshare__esp32_s3_touch_amoled_1_75c
    idf::waveshare__qmi8658)
set_source_files_properties("${entry}" PROPERTIES
    COMPILE_DEFINITIONS "app_main=waveshare_immersive_block_main")
# Keep the upstream LVGL compiler workaround.
idf_component_get_property(lvgl_library lvgl__lvgl COMPONENT_LIB)
target_compile_options(${lvgl_library} PUBLIC -Wno-attributes PRIVATE -Wno-error=cpp)
