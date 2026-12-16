%{
#include <stdio.h>
%}

%option noyywrap

%%
[0-9]+\.[0-9]+ {
    printf("Floating-point number: %s\n", yytext);
}

[0-9]*[13579] {
    printf("Odd number: %s\n", yytext);
}

[0-9]*[02468] {
    printf("Even number: %s\n", yytext);
}

[a-zA-Z_][a-zA-Z0-9_]* {
    printf("Identifier: %s\n", yytext);
}

[ \t\n]+ {
    printf("Whitespace\n");
}

. {
    printf("Unknown token: %s\n", yytext);
}
%%

int main()
{
    printf("input:\n");
    yylex();
    return 0;
}