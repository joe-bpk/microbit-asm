#ifndef LED_H_
#define LED_H_

void led_set(int row, int col, int on);
void led_init(void);
void handle_leds(int led_arr[5][5]);
#endif // LED_H_
