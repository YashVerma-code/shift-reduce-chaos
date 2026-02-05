/* Convert “for-loop”/“do-while loop” to “while loop” without changing the meaning of the program. There may be loops inside loops and so on. Marks are reserved for properly converting “break” and “continue” statements. */

%{
    #include<stdio.h>
    #include<string.h>
    #include "parser.tab.h"
%}

%%

"for" { yylval.str = strdup(yytext);return FOR;}
"("   { yylval.str = strdup(yytext);return OPEN_BRACKET;}
")"   { yylval.str = strdup(yytext);return CLOSE_BRACKET;}
"{"   { yylval.str = strdup(yytext);return OPEN_CURLY_BRAC;}
"}"   { yylval.str = strdup(yytext);return CLOSE_CURLY_BRAC;}
";"   { yylval.str = strdup(yytext); return SEMICOLON;}
"="   { yylval.str = strdup(yytext); return EQUAL_SIGN;}

"++"  { return INC_OPERATOR;}
"--"   { return DEC_OPERATOR;}
"+="   { return PLUS_EQUAL_OPERATOR;}
"-="   { return SUB_EQUAL_OPERATOR;}

"<="   { yylval.str = strdup(yytext); return OPERATOR; }
">="   { yylval.str = strdup(yytext); return OPERATOR; }
"<"    { yylval.str = strdup(yytext); return OPERATOR; }
">"    { yylval.str = strdup(yytext); return OPERATOR; }

[0-9]+ { yylval.str = strdup(yytext); return NUMBER; }

[a-zA-Z_][a-zA-Z0-9_]* {yylval.str = strdup(yytext);return IDENTIFIER;}

[ \t\n]+ ;

.  ;

%%

int yywrap(){
    return 1;
}