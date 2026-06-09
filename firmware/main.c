// Direct hardware macro (forces absolute address, bypasses stack)
#define LED_REG (*((volatile int*)0x80000000))

void delay() {
    // A register-based delay loop. 
    // The empty asm block prevents the -O2 compiler from deleting the loop.
    for (int i = 0; i < 8000000; i++) {
        __asm__ volatile (""); 
    }
}

int main() {
    while(1) {
        LED_REG = 1;
        delay();
        
        LED_REG = 0;
        delay();
    }
    
    return 0; 
}