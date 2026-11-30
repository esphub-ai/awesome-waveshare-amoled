set(factory_main "${factory}/main/example_qspi_with_ram.c")
target_sources(${COMPONENT_LIB} PRIVATE "${factory_main}")
set_source_files_properties("${factory_main}" PROPERTIES COMPILE_DEFINITIONS "app_main=waveshare_factory_main")
target_link_libraries(${COMPONENT_LIB} PRIVATE idf::i2c_bsp idf::gpio_bsp idf::user_app idf::lvgl)
