%{
#include "minilang.tab.h"
%}

%%
"int"          { return INT; }
"if"           { return IF; }
"else"         { return ELSE; }
"while"        { return WHILE; }
"print"        { return PRINT; }

[0-9]+         { yylval.num = atoi(yytext); return NUMBER; }
[a-zA-Z_][a-zA-Z0-9_]* { yylval.id = strdup(yytext); return ID; }

"=="           { return EQ; }
"!="           { return NEQ; }
">="           { return GE; }
"<="           { return LE; }
">"            { return GT; }
"<"            { return LT; }
"="            { return ASSIGN; }
"+"            { return PLUS; }
"-"            { return MINUS; }
"*"            { return MUL; }
"/"            { return DIV; }
";"            { return SEMICOLON; }
"("            { return LPAREN; }
")"            { return RPAREN; }
"{"            { return LBRACE; }
"}"            { return RBRACE; }

[ \t\n]+       ; // ignore whitespace
.              { printf("Unknown char: %s\n", yytext); }

%%
int yywrap() { return 1; }
