#include "player.mh"
#include "int.h"
#include <assert.h>
#include <objc/runtime.h>

static void assertString(str actual, char *expected) {
    long length = 0;
    while (expected[length] != '\0') {
        length++;
    }

    assert(actual.length == length);
    long i;
    for (i = 0; i < length; i++) {
        assert(actual.data[i] == expected[i]);
    }
}

int main(void) {
    str name = fromCString("Ada");
    Player *player = [[Player alloc] initWithName:name health:150 score:-1];

    assert(player != nil);
    assert([player getName].data == name.data);
    assert([player getHealth] == 100);
    assert([player getScore] == 0);

    str healthText = [player getHealthStr];
    str scoreText = [player getScoreStr];
    assertString(healthText, "100");
    assertString(scoreText, "0");

    [player setHealth:-1];
    [player setScore:42];
    assert([player getHealth] == 0);
    assert([player getScore] == 42);
    healthText = [player getHealthStr];
    scoreText = [player getScoreStr];
    assertString(healthText, "0");
    assertString(scoreText, "42");

    char number[12];
    int_to_str(-2147483647 - 1, number);
    assertString(fromCString(number), "-2147483648");

    object_dispose(player);
    return 0;
}
