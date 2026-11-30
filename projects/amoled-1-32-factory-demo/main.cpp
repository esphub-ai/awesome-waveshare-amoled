#include "eh_agent.h"
#include "esp_err.h"

extern "C" void waveshare_factory_main(void);

extern "C" void start_esphub(void)
{
    ESP_ERROR_CHECK(eh_agent_start());
    ESP_ERROR_CHECK(eh_manage_wifi());
}

extern "C" void app_main(void)
{
    waveshare_factory_main();
}
