%{
    #include<stdio.h>
    #include<stdlib.h>
    #include "parser.tab.h"

%}

%%
[a-zA-Z0-9]  { yylval.ch = yytext[0];return CHAR;};
\n  {return 0;};
[\t] ;
. {
    printf("Invalid character: %s\n", yytext);
    exit(1);
};

%%

int yywrap(){
    return 1;
}