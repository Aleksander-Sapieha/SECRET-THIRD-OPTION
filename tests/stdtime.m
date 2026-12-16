#include "stdtime.mh"
#include <assert.h>
#include <signal.h>
#include <time.h>
#include <unistd.h>

static volatile sig_atomic_t interrupted;

static void onAlarm(int signalNumber) {
    (void)signalNumber;
    interrupted = 1;
}

int main(void) {
    struct sigaction action = {0};
    struct timespec start, end;

    action.sa_handler = onAlarm;
    assert(sigemptyset(&action.sa_mask) == 0);
    assert(sigaction(SIGALRM, &action, NULL) == 0);
    assert(clock_gettime(CLOCK_MONOTONIC, &start) == 0);
    alarm(1);
    [StdTime wait:2];
    assert(clock_gettime(CLOCK_MONOTONIC, &end) == 0);

    double elapsed = (end.tv_sec - start.tv_sec)
        + (end.tv_nsec - start.tv_nsec) / 1000000000.0;
    assert(interrupted);
    assert(elapsed >= 1.9);
    return 0;
}
