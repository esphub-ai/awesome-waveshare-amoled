set(entry "${spec_analyzer_example}/main/main.c")
target_sources(${COMPONENT_LIB} PRIVATE "${entry}")
target_link_libraries(${COMPONENT_LIB} PRIVATE idf::bsp_extra idf::espressif__esp-dsp)
set_source_files_properties("${entry}" PROPERTIES
    COMPILE_DEFINITIONS "app_main=waveshare_spec_analyzer_main"
    COMPILE_OPTIONS "-Wno-format")
# Keep the upstream LVGL and audio-player compiler/linker workarounds.
idf_component_get_property(lvgl_library lvgl__lvgl COMPONENT_LIB)
target_compile_options(${lvgl_library} PUBLIC -Wno-attributes PRIVATE -Wno-error=cpp)
idf_build_get_property(build_components BUILD_COMPONENTS)
if("chmorgan__esp-audio-player" IN_LIST build_components AND "esp_driver_i2s" IN_LIST build_components)
    idf_component_get_property(audio_player_lib chmorgan__esp-audio-player COMPONENT_LIB)
    if(TARGET ${audio_player_lib})
        target_link_libraries(${audio_player_lib} PUBLIC idf::esp_driver_i2s)
    endif()
endif()
