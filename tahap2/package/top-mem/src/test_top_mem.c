#include <stdio.h>
#include <string.h>

#define TOKEN "Kelompok1-IK25B-001"

int main(void)
{
    char line[256];
    int ada = 0;
    FILE *f = fopen("/proc/top_mem", "r");

    if (!f) { perror("GAGAL: buka /proc/top_mem"); return 1; }
    while (fgets(line, sizeof(line), f)) {
        fputs(line, stdout);
        if (strstr(line, TOKEN))
            ada = 1;
    }
    fclose(f);
    printf(ada ? "LULUS: token %s muncul\n" : "GAGAL: token %s tidak ada\n", TOKEN);
    return !ada;
}
