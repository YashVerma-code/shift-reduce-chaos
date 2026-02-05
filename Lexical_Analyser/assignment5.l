%{
#include<stdio.h>
%}

%%
[a-zA-Z]+ {
    if(yyleng>=3 && yyleng<=5){
        printf("String: %s\n",yytext);
    }
}
. {}
%%

int main(void){
    yylex();
    return 0;
}

int yywrap(void){
    return 1;
}