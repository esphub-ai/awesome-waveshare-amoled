#include "eh_agent.h"
#include "esp_err.h"

extern "C" void brookesia_factory_main();

extern "C" void app_main()
{
    ESP_ERROR_CHECK(eh_agent_start());
    brookesia_factory_main();
}
