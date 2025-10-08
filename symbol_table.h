#ifndef SYMBOL_TABLE_H
#define SYMBOL_TABLE_H

typedef struct {
    char name[50];
    char type[20];
} Symbol;

extern Symbol symbol_table[100];
extern int symbol_count;

void insert_symbol(char *name, char *type);
int check_symbol(char *name);
void display_symbol_table();
void generate_intermediate_code(const char *id, const char *expr);

#endif
