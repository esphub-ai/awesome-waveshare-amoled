set(factory_main "${waveshare_164_factory_dir}/main/main.c")
target_sources(${COMPONENT_LIB} PRIVATE "${factory_main}")
set_source_files_properties("${factory_main}" PROPERTIES COMPILE_DEFINITIONS "app_main=waveshare_164_factory_main")
target_link_libraries(${COMPONENT_LIB} PRIVATE idf::lvgl idf::i2c_bsp idf::esp_touch idf::user_app)
