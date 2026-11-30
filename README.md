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

## Projects (7)

| Slug | Name | Boards |
| --- | --- | --- |
| `amoled-1-43-hello-display` | ESP32-S3-Touch-AMOLED-1.43 Hello Display | `waveshare/esp32-s3-touch-amoled-1-43` |
| `amoled-1-64-hello-display-v1` | ESP32-S3-Touch-AMOLED-1.64 Hello Display (v1) | `waveshare/esp32-s3-touch-amoled-1-64` |
| `amoled-1-75c-brookesia-demo` | ESP32-S3-Touch-AMOLED-1.75C Brookesia Demo | `waveshare/esp32-s3-touch-amoled-1-75c` |
| `amoled-2-16-brookesia-demo` | ESP32-S3-Touch-AMOLED-2.16 Brookesia Demo | `waveshare/esp32-s3-touch-amoled-2-16` |
| `amoled-2-41-hello-display-v1` | ESP32-S3-Touch-AMOLED-2.41 Hello Display (v1) | `waveshare/esp32-s3-touch-amoled-2-41` |
| `i2c-device` | Waveshare ESP32 AMOLED I2C Device Scan | `waveshare/esp32-s3-touch-amoled-1-43`, `waveshare/esp32-s3-touch-amoled-1-64` |
| `amoled-2-41-rtc-clock` | ESP32-S3-Touch-AMOLED-2.41 RTC Clock | `waveshare/esp32-s3-touch-amoled-2-41` |

## Return to EspHub Bootloader

Hold the listed button while powering on the board. Keep it pressed until the application samples it at startup.

| Board | Button |
|---|---|
| `waveshare/esp32-s3-touch-amoled-2-16` | GPIO18 Button |

For an in-app **Return to EspHub Bootloader** action, include `eh_agent.h` and call `eh_enter_bootloader()` after `eh_agent_start()` succeeds. The device restarts on success. If the call returns an error, report it in the application.

## Custom Partition Layouts

By default a project gets one application slot and a LittleFS `data` partition: 4 MiB on 8 MB boards, 8 MiB on 16 MB boards, and 5.5 MiB on 32 MB boards. A project that needs larger firmware or extra data partitions (speech models, assets, SPIFFS or FAT images) adds `projects/<slug>/partitions.json`:

```json
{
  "app_slot_size": 7340032,
  "partitions": [
    { "label": "model", "type": "data", "subtype": "spiffs", "size": 1048576, "image": true },
    { "label": "storage", "type": "data", "subtype": "spiffs", "size": 6291456, "image": true }
  ]
}
```

- The mutable tail starts at `0x220000`, after the two EspHub Bootloader slots. It holds the `app` slot (`app_slot_size`, a multiple of 64 KiB) followed by up to 15 data partitions in the listed order (sizes are multiples of 4 KiB). The total must fit the smallest declared board: 5.875 MiB on 8 MB, 13.875 MiB on 16 MB and 29.875 MiB on 32 MB boards.
- With a custom layout there is no default `data` partition; declare one if the firmware needs it.
- `"image": true` ships the partition contents with each release. The build runs `idf.py build` and takes the image registered at the partition's offset in `flasher_args.json`, so generate it with `FLASH_IN_PROJECT` (for example `spiffs_create_partition_image(storage <dir> FLASH_IN_PROJECT)`). EspHub writes it as a raw partition image when it installs the release. EspHub does not write image contents to partitions declared without an image.

## Native Factory Firmware Status

| Board | Candidate | Status |
| --- | --- | --- |
| ESP32-S3-Touch-AMOLED-1.32 | 08_FactoryProgram | Publication skipped. The generated GUI explicitly carries an NXP proprietary notice. No grant covering public redistribution of this ESP32-S3 firmware was found. The local ESP-IDF 5.5.4 and EspHub SDK 9.1.0 build was 5,559,136 bytes after lossless RGB565 packing and fits the 6,160,384-byte mutable tail. Host simulation exercised the RGB test, diagnostics, brightness control, and touch screen. [Generated GUI](https://github.com/waveshareteam/ESP32-S3-Touch-AMOLED-1.32/blob/6a61e11d24bfab5686181e34ca7dee3e55e774d2/Example/ESP-IDF/08_FactoryProgram/components/ui_bsp/generated/setup_scr_screen.c#L1-L8) · [NXP terms](https://docs.mcuxpresso.nxp.com/guiguider/latest/About/LICENSE.html) |
| ESP32-S3-Touch-AMOLED-1.43C | factory | The vendor app image is 6,270,704 bytes. The 8 MB board has 6,160,384 bytes in its mutable tail, leaving a maximum 5,111,808-byte app slot with the vendor's 1 MiB model partition. [Vendor image](https://github.com/waveshareteam/ESP32-S3-Touch-AMOLED-1.43C/blob/8cea11ddae6167dd591d1f5465fd7b615080360f/firmware/ESP32-S3-Touch-AMOLED-1.43C_FactoryOnly_20261027.bin) · [Vendor partition table](https://github.com/waveshareteam/ESP32-S3-Touch-AMOLED-1.43C/blob/8cea11ddae6167dd591d1f5465fd7b615080360f/examples/factory/partitions.csv) |
| ESP32-S3-Touch-AMOLED-1.64 V2 | 07_FactoryProgram | Publication skipped. The generated GUI carries an explicit NXP proprietary notice, and the review found no grant covering redistribution of the factory UI for ESP32-S3. No port build or simulation. [Generated GUI](https://github.com/waveshareteam/ESP32-S3-Touch-AMOLED-1.64-v2/blob/21b952243d306692774f3b5bfeb3eb5cff10f851/ESP-IDF/07_FactoryProgram/components/ui_bsp/generated/setup_scr_screen.c#L1-L8) · [NXP terms](https://docs.mcuxpresso.nxp.com/guiguider/latest/About/LICENSE.html) |
| ESP32-S3-AMOLED-1.91 | 07_FactoryProgram | Publication skipped. The generated GUI carries an explicit NXP proprietary notice, and the review found no grant covering redistribution of the factory UI for ESP32-S3. No port build or simulation. [Generated GUI](https://github.com/waveshareteam/ESP32-S3-AMOLED-1.91/tree/e134d3055101d2751e93124417e132e0c01af8a3/02_Example/ESP-IDF/07_FactoryProgram/components/ui_bsp/generated) · [NXP terms](https://docs.mcuxpresso.nxp.com/guiguider/latest/About/LICENSE.html) |
| ESP32-S3-Touch-AMOLED-1.43 | factory | Publication skipped. The generated GUI carries an explicit NXP proprietary notice. The upstream repository has an Apache-2.0 license, and the review found no separate grant covering public distribution of the generated GUI in this ESP32-S3 factory firmware. [Generated GUI](https://github.com/waveshareteam/ESP32-S3-Touch-AMOLED-1.43/blob/39154b69667ae35597c326768c9811de727f7e3f/examples/factory/components/ui_bsp/generated/setup_scr_screen.c#L1-L8) · [NXP terms](https://docs.mcuxpresso.nxp.com/guiguider/latest/About/LICENSE.html) |
| ESP32-S3-Touch-AMOLED-2.41 (V2 hardware only) | factory | Publication skipped. The generated GUI carries an explicit NXP proprietary notice. The upstream repository has an Apache-2.0 license, and the review found no separate grant covering public distribution of the generated GUI in this ESP32-S3 factory firmware. [Generated GUI](https://github.com/waveshareteam/ESP32-S3-Touch-AMOLED-2.41/blob/98d8d3aa6f1dbba71cb7845990a64e7ddf511ff6/examples/factory/components/ui_bsp/generated/setup_scr_screen.c#L1-L8) · [NXP terms](https://docs.mcuxpresso.nxp.com/guiguider/latest/About/LICENSE.html) |
