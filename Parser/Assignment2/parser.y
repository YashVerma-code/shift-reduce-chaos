%{
    #include<stdio.h>
    #include<stdlib.h>
    int yylex();
    void yyerror(const char *s);
    char str[1024];
    int i=0;
%}

%union{
  char ch;
}

%token <ch> CHAR

%%
S : S CHAR {str[i++]=$2;}
    | CHAR  {str[i++]=$1;}
    ;
%%

int main(){
    printf("Enter the expression : ");
    yyparse();
    str[i]='\0';

    int l=0,r=i-1;
    while(l<r){
      if(str[l]!=str[r]){
          printf("String is not palindrome\n");
          return 0;
      }
      l++;
      r--;
    }
    printf("String is palindrome\n");
    return 0;
}
void yyerror(const char*s){
    printf("Error occured: %s\n",s);
    return ;

}