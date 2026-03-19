#include "led.h"

int* zeroed_array()
{
    static int zeroed[5][5] = { 0 };  // zero-initialized once
    return (int*) zeroed;
}

void run()
{
    int (*led_arr)[5] = (int (*)[5]) zeroed_array();  // pointer to rows

    led_arr[2][2] = 100;

    while (1) {
        handle_leds(led_arr);
    }
}
