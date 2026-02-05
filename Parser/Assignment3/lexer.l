%{
   #include<stdio.h>
   #include<stdlib.h>
   #include "parser.tab.h"
   int yywrap(); 
   int invalid_input=0;   
%}

%%
[(]  {return OPEN_BRACKET;};
[)]  {return CLOSING_BRACKET;};
\n   {return 0;};
[\t]  ;
.    {invalid_input=1; return 0;};
%%

int yywrap(){
    return 1;
}