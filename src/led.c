#include "led.h"

static void delay(volatile int count)
{
    while (count--);
}

void led_set_on(int row, int col, int brightness)
{
    for (int i = 0; i < brightness; i++) {
        led_set(row, col, 1);
        delay(50);
        led_set(row, col, 0);
    }
}

void handle_leds(int led_arr[5][5])
{
    for (int x = 0; x < 5; x++) {
        for (int y = 0; y < 5; y++) {
            led_set_on(x + 1, y + 1, led_arr[x][y]);
        }
    }
}
