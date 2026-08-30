#include <stdio.h>
#include <unistd.h>

int main() {
    printf("\n========================================\n");
    printf(" Hello from My Custom C Program in OS! \n");
    printf(" Current Process ID (PID): %d\n", getpid());
    printf("========================================\n\n");
    return 0;
}
