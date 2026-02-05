%{
    #include<stdio.h>
    #include<string.h>

    int yylex();
    void yyerror(const char*s);
    char* loop_op;
%}

%union {
    char *str;
}

%token <str> IDENTIFIER
%token <str> OPERATOR
%token <str> NUMBER

%type  <str> stmt

%token FOR 
%token OPEN_BRACKET
%token CLOSE_BRACKET
%token OPEN_CURLY_BRAC
%token CLOSE_CURLY_BRAC
%token SEMICOLON
%token EQUAL_SIGN

%token INC_OPERATOR
%token DEC_OPERATOR
%token PLUS_EQUAL_OPERATOR
%token SUB_EQUAL_OPERATOR


%%
S : FOR OPEN_BRACKET
opt_type IDENTIFIER EQUAL_SIGN NUMBER SEMICOLON
IDENTIFIER OPERATOR NUMBER SEMICOLON
IDENTIFIER opr
CLOSE_BRACKET
OPEN_CURLY_BRAC stmt CLOSE_CURLY_BRAC
{
    printf("%s = %s;\n", $4, $6);
    printf("while(%s %s %s) {\n", $8, $9, $10);
    printf("    %s%s;\n", $12, loop_op);
    printf("}\n");
}
;
opr: 
    INC_OPERATOR { loop_op="++";}
    | DEC_OPERATOR {loop_op="--";}
    | PLUS_EQUAL_OPERATOR {loop_op="+=";} | SUB_EQUAL_OPERATOR {loop_op="-=";}

stmt : IDENTIFIER INC_OPERATOR SEMICOLON
{
    char *buf = malloc(64);
    sprintf(buf, "%s++;", $1);
    $$ = buf;
}
;


opt_type
    : IDENTIFIER  {printf("%s ",$1);} /* int, long, etc */
    ;


%%


int main(){
    yyparse();
}
void yyerror(const char* s){
    printf("Error: %s\n",s);
}