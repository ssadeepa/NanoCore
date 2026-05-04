// firmware for NanoCore
// blinks LEDs and sends a message over UART on boot

#include <stdint.h>
#include <gpio_regs.h>
#include <uart_regs.h>

// wait until the UART is free, then send one byte
void uart_send_char(uint8_t ch)
{
    while (UCSR->U_STAT_bf.READY == 0)
        ;
    UCSR->U_DATA      = ch;
    UCSR->U_CTRL_bf.START = 1;   // START is self-clearing, just pulse it
}

void uart_send_str(const uint8_t *str)
{
    for (uint32_t i = 0; str[i] != '\0'; i++) {
        uart_send_char(str[i]);
    }
}

// crude busy-wait, tuned for simulation visibility
void delay_short(void)
{
    for (volatile uint32_t i = 0; i < 10; i++)
        ;
}

int main(void)
{
    uart_send_str((const uint8_t *)"Hello from NanoCore!\r\n");

    GCSR->GPIO_0 = 0x55;

    // alternate between 01010101 and 10101010 forever
    while (1) {
        GCSR->GPIO_0 = 0x55;
        delay_short();
        GCSR->GPIO_0 = 0xAA;
        delay_short();
    }

    return 0;
}
