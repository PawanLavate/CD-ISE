


%{
    #define RED     "\x1b[31m"
#define GREEN   "\x1b[32m"
#define YELLOW  "\x1b[33m"
#define BLUE    "\x1b[34m"
#define MAGENTA "\x1b[35m"
#define CYAN    "\x1b[36m"
#define RESET   "\x1b[0m"

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "symbol_table.h"

int yylex(void);
void yyerror(const char *s);
extern int yydebug;
%}

%define parse.error verbose
%debug

%union {
    int num;
    char *id;
}

%token <num> NUMBER
%token <id> ID

%token INT IF ELSE WHILE PRINT
%token ASSIGN PLUS MINUS MUL DIV SEMICOLON LPAREN RPAREN LBRACE RBRACE
%token EQ NEQ GT LT GE LE

%type <id> expression condition

%%

program : stmt_list ;

stmt_list : stmt_list stmt
          | /* empty */ ;

stmt : decl_stmt
     | assign_stmt
     | if_stmt
     | while_stmt
     | print_stmt ;

decl_stmt : INT ID SEMICOLON { insert_symbol($2, "int"); }

assign_stmt : ID ASSIGN expression SEMICOLON {
                if (!check_symbol($1))
                    printf("Error: variable %s not declared\n", $1);
                else 
                    generate_intermediate_code($1, $3);
             }

if_stmt : IF LPAREN condition RPAREN LBRACE stmt_list RBRACE
          | IF LPAREN condition RPAREN LBRACE stmt_list RBRACE
            ELSE LBRACE stmt_list RBRACE ;

while_stmt : WHILE LPAREN condition RPAREN LBRACE stmt_list RBRACE ;

print_stmt : PRINT LPAREN expression RPAREN SEMICOLON ;

expression
    : expression PLUS expression     { 
        char temp[100];
        sprintf(temp, "%s + %s", $1, $3);
        $$ = strdup(temp);
      }
    | expression MINUS expression    { 
        char temp[100];
        sprintf(temp, "%s - %s", $1, $3);
        $$ = strdup(temp);
      }
    | expression MUL expression      { 
        char temp[100];
        sprintf(temp, "%s * %s", $1, $3);
        $$ = strdup(temp);
      }
    | expression DIV expression      { 
        char temp[100];
        sprintf(temp, "%s / %s", $1, $3);
        $$ = strdup(temp);
      }
    | NUMBER                         {
        char buf[32];
        sprintf(buf, "%d", $1);
        $$ = strdup(buf);
      }
    | ID                             { $$ = $1; }
    | LPAREN expression RPAREN       { $$ = $2; }
    ;

condition
    : expression GE expression { 
        char temp[100]; sprintf(temp, "%s >= %s", $1, $3); $$ = strdup(temp); }
    | expression LE expression { 
        char temp[100]; sprintf(temp, "%s <= %s", $1, $3); $$ = strdup(temp); }
    | expression EQ expression { 
        char temp[100]; sprintf(temp, "%s == %s", $1, $3); $$ = strdup(temp); }
    | expression NEQ expression { 
        char temp[100]; sprintf(temp, "%s != %s", $1, $3); $$ = strdup(temp); }
    | expression GT expression { 
        char temp[100]; sprintf(temp, "%s > %s", $1, $3); $$ = strdup(temp); }
    | expression LT expression { 
        char temp[100]; sprintf(temp, "%s < %s", $1, $3); $$ = strdup(temp); }
    ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Syntax error: %s\n", s);
}

int main(void) {
    printf(MAGENTA "\n╔════════════════════════════════════════╗\n" RESET);
printf(YELLOW "║        MiniLang Compiler v1.0          ║\n" RESET);
printf(MAGENTA "╚════════════════════════════════════════╝\n\n" RESET);

    printf("\n" CYAN "[Phase 1] Lexical Analysis" RESET "\n");
printf("----------------------------------------\n");
printf(GREEN "Tokens Identified:\n" RESET);

printf("\n" CYAN "[Phase 2] Syntax Analysis" RESET "\n");
printf("----------------------------------------\n");
if (yyparse() == 0)
    printf(GREEN "Syntax Analysis Successful ✅\n" RESET);
else
    printf(RED "❌ Syntax Error Detected\n" RESET);

printf("\n" CYAN "[Phase 3] Semantic Analysis" RESET "\n");
printf("----------------------------------------\n");
display_symbol_table();

printf("\n" CYAN "[Phase 4] Intermediate Code Generation" RESET "\n");
printf("----------------------------------------\n");
printf(YELLOW "(Generated during parsing)\n" RESET);

printf("\n" CYAN "[Phase 5] Compilation Summary" RESET "\n");
printf("----------------------------------------\n");
printf(GREEN "Compilation Completed Successfully!\n" RESET);


    return 0;
}
