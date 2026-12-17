#include "hamming.h"
#include <string.h>

int compute(const char *lhs, const char *rhs)
{
    int distance = 0;
    size_t i;
    size_t length = strlen(lhs);

    if (length != strlen(rhs))
        return -1;
    for (i = 0; i < length; i++)
    {
        if (lhs[i] != rhs[i])
            distance++;
    }
    return (distance);
}
