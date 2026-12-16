#include "random.mh"
#include <limits.h>
#include <objc/runtime.h>

int main(int argc, char **argv) {
    Random *first = [[Random alloc] initWithSeed:LONG_MIN];
    Random *second = [[Random alloc] initWithSeed:LONG_MIN];
    Random *other = [[Random alloc] initWithSeed:LONG_MAX];
    int different = 0;
    int i;

    if (argc > 1) {
        [first nextLong:argv[1][0] == '0' ? 0 : -1];
        return 1;
    }

    for (i = 0; i < 1000; i++) {
        long value = [first nextLong:LONG_MAX];
        long matching = [second nextLong:LONG_MAX];
        long otherValue = [other nextLong:LONG_MAX];
        if (value < 0 || value >= LONG_MAX || value != matching ||
            otherValue < 0 || otherValue >= LONG_MAX) {
            return 1;
        }
        if (value != otherValue) {
            different = 1;
        }
    }
    if (!different || [first nextLong:1] != 0) {
        return 1;
    }
    for (i = 0; i < 1000; i++) {
        long value = [first nextLong:7];
        if (value < 0 || value >= 7) {
            return 1;
        }
    }

    object_dispose(first);
    object_dispose(second);
    object_dispose(other);
    return 0;
}
