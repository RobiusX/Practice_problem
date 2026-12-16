%{
#include <stdio.h>
#include "parser.tab.h"
%}

%option noyywrap

%%
[0-9]       { printf("Token: DIGIT (%s)\n", yytext); return DIGIT; }
"+"         { printf("Token: PLUS\n");               return PLUS;  }
"*"         { printf("Token: MUL\n");                return MUL;   }
[ \t]+      { /* ignore spaces and tabs */ }
\n          { return 0; /* end of input */ }
.           { printf("Invalid character: %s\n", yytext); return yytext[0]; }
%%