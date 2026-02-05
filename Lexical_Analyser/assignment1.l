%{
#include<stdio.h>
int vow=0;
int con=0;
%}

%%
[aeiouAEIOU] {vow++;}
[^a-zA-Z] {}
[^aeiouAEIOU] {con++;}
%%

int main(void)
{
    yylex();
    printf("vowels =%d\n",vow);
    printf("consonants= %d\n",con);
    return 0;
}

int yywrap(void)
{
    return 1;
}

