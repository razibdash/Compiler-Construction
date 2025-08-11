%{
#include<stdio.h>
void yyerror(char *s);
int yylex();
%}

%token IF ELSE SWITCH CASE DEFAULT BREAK
%token ASSIGN INCLUDE PRINTF RETURN MAIN
%token COLON COMA NOT_E AND SINGLE_QUOTE SEMI STRING_LITERAL
%token LP RP LCB RCB 
%token ADD SUB MUL DIV INT_TYPE SCANF CHAR_TYPE FLOAT_NUM INT_NUM ID UNKNOWN



%start program 

%%

program:stmts
       ;
stmts:header_statemnt  main_fun 
     ;
header_statemnt : INCLUDE
                ;
main_fun:INT_TYPE  MAIN  LP  RP LCB insial_st assint_st  prnt_st  scn_st swt_st
        ;
insial_st:CHAR_TYPE expr SEMI
         ;
assint_st:INT_TYPE expr ASSIGN INT_NUM COMA INT_TYPE ASSIGN INT_NUM
         ;
prnt_st:PRINTF LP STRING_LITERAL RP SEMI 
       ;
scn_st: SCANF LP STRING_LITERAL COMA AND expr RP SEMI 
      ;
swt_st:SWITCH LP expr RP LCB case_list
      ;
case_list:case_list case_stmt
         |case_stmt
         ;
case_list:CASE SINGLE_QUOTE ADD SINGLE_QUOTE COLON 
         ;
case_stmt:PRINTF LP STRING_LITERAL COMA expr ADD expr RP SEMI BREAK
         
         ;
expr:ID|INT_NUM
       ;
%%

void yyerror(char *s)
{
    fprintf(stderr, "error: %s", s);
}

int main()
{
    yyparse();
    printf("Parsing Finished\n");
}
