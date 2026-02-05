%{
#include<stdio.h>

%}

%%
[^a-zA-Z\n]   { printf("Non-alphabet character found: %s\n", yytext); }
. {}
%%

int main(void){
    yylex();
    return 0;
}

int yywrap(void){
    return 1;
}