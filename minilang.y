
%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "symbol_table.h"

int yylex(void);
void yyerror(const char *s);
%}
%union {
    int num;
    char *id;
}


%token INT IF ELSE WHILE PRINT ID NUMBER
%token ASSIGN PLUS MINUS MUL DIV SEMICOLON LPAREN RPAREN LBRACE RBRACE
%token EQ NEQ GT LT GE LE
%token <num> NUMBER
%token <id> ID
%type <id> expression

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
             }

if_stmt : IF LPAREN expression RPAREN LBRACE stmt_list RBRACE
          | IF LPAREN expression RPAREN LBRACE stmt_list RBRACE
            ELSE LBRACE stmt_list RBRACE ;

while_stmt : WHILE LPAREN expression RPAREN LBRACE stmt_list RBRACE ;

print_stmt : PRINT LPAREN expression RPAREN SEMICOLON ;

expression : expression PLUS expression
           | expression MINUS expression
           | expression MUL expression
           | expression DIV expression
           | NUMBER
           | ID
           | LPAREN expression RPAREN
           | expression EQ expression
           | expression NEQ expression
           | expression GT expression
           | expression LT expression
           | expression GE expression
           | expression LE expression ;
%%
void yyerror(const char *s) {
    fprintf(stderr, "Syntax error: %s\n", s);
}

int main() {
    yyparse();
    print_symbol_table();
    return 0;
}
