#include <unistd.h>

int main() {
    char* msg = "Hello world\n";
    write(1, msg, 12); // fd=1 (stdout), buffer, length
    _exit(0);
}   