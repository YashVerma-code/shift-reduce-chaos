%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

char *switch_var;
int first_case = 1;

void yyerror(const char *s);
int yylex();
%}

%union {
    int num;
    char *str;
}

%token SWITCH CASE DEFAULT BREAK
%token NUMBER ID
%token LPAREN RPAREN LBRACE RBRACE COLON SEMICOLON

%type <str> ID
%type <num> NUMBER
%type <str> stmt

%%

program
    : switch_stmt
    ;

switch_stmt
    : SWITCH LPAREN ID
      {
          switch_var = strdup($3);
          first_case = 1;
      }
      RPAREN LBRACE cases default_opt RBRACE
    ;


cases
    : cases case_stmt
    | case_stmt
    ;

case_stmt
    : CASE NUMBER COLON stmt BREAK SEMICOLON
      {
        if (first_case) {
            printf("if(%s == %d) {\n", switch_var, $2);
            first_case = 0;
        } else {
            printf("else if(%s == %d) {\n", switch_var, $2);
        }
        printf("    %s\n", $4);
        printf("}\n");
      }
    ;

default_opt
    : DEFAULT COLON stmt
      {
        printf("else {\n");
        printf("    %s\n", $3);
        printf("}\n");
      }
    | 
    ;

stmt
    : ID '=' NUMBER SEMICOLON
      {
        char *buf = malloc(100);
        sprintf(buf, "%s = %d;", $1, $3);
        $$ = buf;
      }
    ;

%%

void yyerror(const char *s) {
    printf("Error: %s\n", s);
}

int main() {
    yyparse();
    return 0;
}