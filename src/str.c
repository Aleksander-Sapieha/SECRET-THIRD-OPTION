#include "str.h"
#include <stdlib.h>

str createStr(char *data, long length) {
    str string;
    string.data = data;
    string.length = length;
    return string;
}

str resetStr(str string) {
    string.data = NULL;
    string.length = 0;
    return string;
}

str fromCString(char *cString) {
    str string;
    string.data = cString;
    string.length = 0;
    while (cString[string.length] != '\0') {
        string.length++;
    }
    return string;
}

char *fromStr(str string) {
    return string.data;
}