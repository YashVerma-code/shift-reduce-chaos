%{
#include<stdio.h>
#include<stdlib.h>
int yylex();
void yyerror(const char *s);
%}

%token A 
%token B

%%
S : A S B |
%%

int main(){
    printf("Enter expression: ");
    if(yyparse()==0){
        printf("Valid Expression\n");
    }
    return 0;
}

void yyerror(const char* s){
    printf("Invalid expression\n");
}