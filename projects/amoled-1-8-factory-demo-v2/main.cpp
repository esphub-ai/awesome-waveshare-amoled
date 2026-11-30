#include "eh_agent.h"
#include "esp_err.h"

extern "C" void waveshare_amoled_18_main();

extern "C" void app_main()
{
    ESP_ERROR_CHECK(eh_agent_start());
    waveshare_amoled_18_main();
}
