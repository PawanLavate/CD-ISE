// symbol_table.c
#include <stdio.h>
#include <string.h>
#include "symbol_table.h"

typedef struct {
    char name[50];
    char type[20];
} Symbol;

Symbol table[100];
int count = 0;

void insert_symbol(char *name, char *type) {
    strcpy(table[count].name, name);
    strcpy(table[count].type, type);
    count++;
}

int check_symbol(char *name) {
    for (int i = 0; i < count; i++)
        if (strcmp(table[i].name, name) == 0)
            return 1;
    return 0;
}

void print_symbol_table() {
    printf("\n--- Symbol Table ---\n");
    for (int i = 0; i < count; i++)
        printf("%s : %s\n", table[i].name, table[i].type);
}
// symbol_table.h
#ifndef SYMBOL_TABLE_H
#define SYMBOL_TABLE_H
void insert_symbol(char *name, char *type);
int check_symbol(char *name);
void print_symbol_table();
#endif
