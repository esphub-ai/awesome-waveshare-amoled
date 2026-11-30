# awesome-waveshare-amoled

EspHub projects and firmware examples for Waveshare ESP32 AMOLED series.

## Supported Boards (11)

- `waveshare/esp32-s3-amoled-1-91`
- `waveshare/esp32-s3-touch-amoled-1-32`
- `waveshare/esp32-s3-touch-amoled-1-43`
- `waveshare/esp32-s3-touch-amoled-1-43c`
- `waveshare/esp32-s3-touch-amoled-1-64`
- `waveshare/esp32-s3-touch-amoled-1-75`
- `waveshare/esp32-s3-touch-amoled-1-75c`
- `waveshare/esp32-s3-touch-amoled-1-8`
- `waveshare/esp32-s3-touch-amoled-2-06`
- `waveshare/esp32-s3-touch-amoled-2-16`
- `waveshare/esp32-s3-touch-amoled-2-41`

## Projects (17)

| Slug | Name | Boards |
| --- | --- | --- |
| `amoled-1-91-hello-display` | ESP32-S3-AMOLED-1.91 Hello Display | `waveshare/esp32-s3-amoled-1-91` |
| `amoled-1-32-hello-display` | ESP32-S3-Touch-AMOLED-1.32 Hello Display | `waveshare/esp32-s3-touch-amoled-1-32` |
| `amoled-1-43-hello-display` | ESP32-S3-Touch-AMOLED-1.43 Hello Display | `waveshare/esp32-s3-touch-amoled-1-43` |
| `amoled-1-43c-hello-display` | ESP32-S3-Touch-AMOLED-1.43C Hello Display | `waveshare/esp32-s3-touch-amoled-1-43c` |
| `amoled-1-75-hello-display` | ESP32-S3-Touch-AMOLED-1.75 Hello Display | `waveshare/esp32-s3-touch-amoled-1-75` |
| `amoled-1-75c-hello-display` | ESP32-S3-Touch-AMOLED-1.75C Hello Display | `waveshare/esp32-s3-touch-amoled-1-75c` |
| `amoled-2-06-hello-display` | ESP32-S3-Touch-AMOLED-2.06 Hello Display | `waveshare/esp32-s3-touch-amoled-2-06` |
| `amoled-2-16-hello-display` | ESP32-S3-Touch-AMOLED-2.16 Hello Display | `waveshare/esp32-s3-touch-amoled-2-16` |
| `amoled-1-64-hello-display-v1` | ESP32-S3-Touch-AMOLED-1.64 Hello Display (v1) | `waveshare/esp32-s3-touch-amoled-1-64` |
| `amoled-1-8-hello-display-v1` | ESP32-S3-Touch-AMOLED-1.8 Hello Display (v1) | `waveshare/esp32-s3-touch-amoled-1-8` |
| `amoled-2-41-hello-display-v1` | ESP32-S3-Touch-AMOLED-2.41 Hello Display (v1) | `waveshare/esp32-s3-touch-amoled-2-41` |
| `hello-display-v1-1` | ESP32-S3-Touch-AMOLED-1.64 Hello Display (v1.1) | `waveshare/esp32-s3-touch-amoled-1-64` |
| `amoled-1-8-hello-display-v2` | ESP32-S3-Touch-AMOLED-1.8 Hello Display (v2) | `waveshare/esp32-s3-touch-amoled-1-8` |
| `amoled-2-41-hello-display-v2` | ESP32-S3-Touch-AMOLED-2.41 Hello Display (v2) | `waveshare/esp32-s3-touch-amoled-2-41` |
| `i2c-device` | Waveshare ESP32 AMOLED I2C Device Scan | `waveshare/esp32-s3-touch-amoled-1-43`, `waveshare/esp32-s3-touch-amoled-1-64` |
| `amoled-1-8-rtc-clock` | ESP32-S3-Touch-AMOLED-1.8 RTC Clock | `waveshare/esp32-s3-touch-amoled-1-8` |
| `amoled-2-41-rtc-clock` | ESP32-S3-Touch-AMOLED-2.41 RTC Clock | `waveshare/esp32-s3-touch-amoled-2-41` |

## Return to EspHub Bootloader

Hold the listed button while powering on the board. Keep it pressed until the application samples it at startup.

| Board | Button |
|---|---|
| `waveshare/esp32-s3-touch-amoled-2-16` | GPIO18 Button |

For an in-app **Return to EspHub Bootloader** action, include `eh_agent.h` and call `eh_enter_bootloader()` after `eh_agent_start()` succeeds. The device restarts on success. If the call returns an error, report it in the application.
