%{
    #include<stdio.h>
    #include<stdlib.h>
    int yylex();
    void yyerror(const char* s); 
    extern int invalid_input;    
%}

%token OPEN_BRACKET
%token CLOSING_BRACKET

%%
S : OPEN_BRACKET S CLOSING_BRACKET S | ;
%%

int main(){
    printf("Enter the expression: ");
    if(yyparse()==0 && !invalid_input)printf("Balanced parenthesis \n");
    return 0;
}

void yyerror(const char* s){
    if(invalid_input){
        printf("Invalid Input\n");
    }else printf("Impbalance parenthesis\n");
    return;
}