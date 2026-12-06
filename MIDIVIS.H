/* DECwindows visualizer API: only foreground code calls Xlib. */
#ifndef MIDIVIS_H
#define MIDIVIS_H
#include <signal.h>
int visual_open(void);
int visual_demo(volatile sig_atomic_t *stop);
int visual_run(unsigned short channel, volatile sig_atomic_t *stop);
void visual_close(void);
#endif
