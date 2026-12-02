// SPDX-License-Identifier: MIT
#include "eh_agent.h"

void waveshare_immersive_block_main(void);

void app_main(void)
{
    ESP_ERROR_CHECK(eh_agent_start());
    ESP_ERROR_CHECK(eh_manage_wifi());
    waveshare_immersive_block_main();
}
