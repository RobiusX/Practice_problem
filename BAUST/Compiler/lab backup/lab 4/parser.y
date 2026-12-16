
%{
#include <stdio.h>
int yylex(void);
void yyerror(const char *s);
%}

%token DIGIT PLUS MUL
%start E

%%
E : E PLUS T | T ;
T : T MUL F | F ;
F : DIGIT ;
%%

void yyerror(const char *s)
{
    printf("%s\n", s);
}

int main()
{
    if (yyparse() == 0)
        printf("Parsing Successful\n");

    return 0;
}
