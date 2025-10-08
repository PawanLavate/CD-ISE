%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "minilang.tab.h"
%}

%%
"int"          { printf("  INT\n"); return INT; }
"if"           { printf("  IF\n"); return IF; }
"else"         { printf("  ELSE\n"); return ELSE; }
"while"        { printf("  WHILE\n"); return WHILE; }
"print"        { printf("  PRINT\n"); return PRINT; }

[0-9]+         { printf("  NUMBER (%s)\n", yytext); yylval.num = atoi(yytext); return NUMBER; }
[a-zA-Z_][a-zA-Z0-9_]* { printf("  ID (%s)\n", yytext); yylval.id = strdup(yytext); return ID; }

"=="           { printf("  EQ\n"); return EQ; }
"!="           { printf("  NEQ\n"); return NEQ; }
">="           { printf("  GE\n"); return GE; }
"<="           { printf("  LE\n"); return LE; }
">"            { printf("  GT\n"); return GT; }
"<"            { printf("  LT\n"); return LT; }
"="            { printf("  ASSIGN\n"); return ASSIGN; }
"+"            { printf("  PLUS\n"); return PLUS; }
"-"            { printf("  MINUS\n"); return MINUS; }
"*"            { printf("  MUL\n"); return MUL; }
"/"            { printf("  DIV\n"); return DIV; }
";"            { printf("  SEMICOLON\n"); return SEMICOLON; }
"("            { printf("  LPAREN\n"); return LPAREN; }
")"            { printf("  RPAREN\n"); return RPAREN; }
"{"            { printf("  LBRACE\n"); return LBRACE; }
"}"            { printf("  RBRACE\n"); return RBRACE; }

[ \t\n]+       ;
.              { printf("  Unknown character: %s\n", yytext); }

%%
int yywrap() { return 1; }

