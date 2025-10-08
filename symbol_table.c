#include "colors.h"
#include "symbol_table.h"
#include <stdio.h>
#include <string.h>


Symbol symbol_table[100];
int symbol_count = 0;

void insert_symbol(char *name, char *type) {
    strcpy(symbol_table[symbol_count].name, name);
    strcpy(symbol_table[symbol_count].type, type);
    symbol_count++;
}

int check_symbol(char *name) {
    for (int i = 0; i < symbol_count; i++)
        if (strcmp(symbol_table[i].name, name) == 0)
            return 1;
    return 0;
}

void generate_intermediate_code(const char *id, const char *expr) {
    printf(BLUE "t1 = " GREEN "%s\n" RESET, expr);
    printf(BLUE "%s = " GREEN "t1\n" RESET, id);
}


void display_symbol_table() {
    printf(MAGENTA "Symbol Table:\n" RESET);
    for (int i = 0; i < symbol_count; i++) {
        printf("  " CYAN "%-10s" RESET " : " YELLOW "%s\n" RESET,
               symbol_table[i].name, symbol_table[i].type);
    }
}

