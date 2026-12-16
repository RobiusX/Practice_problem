%{
#include <stdio.h>
%}

%option noyywrap

%%

"int"|"if"|"return"     { printf("%s : KEYWORD\n", yytext); }

[a-zA-Z_][a-zA-Z0-9_]*  { printf("%s : IDENTIFIER\n", yytext); }

[0-9]+                  { printf("%s : NUMBER\n", yytext); }

"=="                    { printf("%s : RELATIONAL OPERATOR\n", yytext); }
"="                     { printf("%s : ASSIGNMENT OPERATOR\n", yytext); }
"+"|"-"|"*"|"/"         { printf("%s : ARITHMETIC OPERATOR\n", yytext); }

"("|")"|"{"|"}"|";"|"," { printf("%s : SYMBOL\n", yytext); }

[ \t\n]+                { /* skip whitespace */ }

.                       { printf("%s : UNKNOWN\n", yytext); }

%%

int main()
{
    yylex();
    return 0;
}