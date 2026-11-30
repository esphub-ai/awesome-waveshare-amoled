#include "eh_agent.h"
#include "esp_err.h"

extern "C" void waveshare_factory_main(void);

extern "C" void app_main(void)
{
    ESP_ERROR_CHECK(eh_agent_start());
    waveshare_factory_main();
}
