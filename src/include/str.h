#ifndef STR_H
#define STR_H

typedef struct{
    char *data;
    long length;
} str;

str createStr(char *data, long length);
str resetStr(str string);
str fromCString(char *cString);
char *fromStr(str string);

#endif // STR_H