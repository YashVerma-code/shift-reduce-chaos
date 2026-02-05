%{
#include<stdio.h>
int pos=0,neg=0,posfrac=0,negfrac=0;
%}

%%
[a-zA-Z]+ {}
[-][0-9]+ {
    neg++;
}
[0-9]+[^.] {
    pos++;
}
[0-9]+[.][0-9]+ {posfrac++;}
[-][0-9]+[.][0-9]+ {negfrac++;} 
. | \n {}
%%

int main(void){
   yylex();
   printf("Positive: %d\nNegative: %d\nPositive fraction: %d\nNegative fraction: %d\n",pos,neg,posfrac,negfrac);
   return 0;
}

int yywrap(void){
  return 1;
}
