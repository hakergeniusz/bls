/* Terminal width probe for bls grid layout. */
#ifdef _WIN32
#include <windows.h>
int bls_terminal_width(void) {
    HANDLE h = GetStdHandle(STD_OUTPUT_HANDLE);
    CONSOLE_SCREEN_BUFFER_INFO info;
    if (h != INVALID_HANDLE_VALUE && GetConsoleScreenBufferInfo(h, &info)) {
        return (int)(info.srWindow.Right - info.srWindow.Left + 1);
    }
    return 0;
}
#else
#include <sys/ioctl.h>
#include <unistd.h>
int bls_terminal_width(void) {
    struct winsize ws;
    if (ioctl(1, TIOCGWINSZ, &ws) == 0 && ws.ws_col > 0) return (int)ws.ws_col;
    return 0;
}
#endif
