%{
#include<stdio.h>
void yyerror(char *s);
int yylex();
%}

%token FOR LP INT_TYPE ID ASSIGN INT_NUM SEMI LT INC RP LCB WHILE LSB RSB GT SUB RCB

%start stmts


%%

stmts : stmts stmt | ;

stmt :for_stmt
     | while_stmt 
     | assign_stmt;

for_stmt: FOR LP INT_TYPE ID ASSIGN INT_NUM SEMI ID LT INT_NUM SEMI ID INC RP LCB stmts RCB;

while_stmt: WHILE LP ID LSB ID RSB GT INT_NUM RP LCB stmts RCB;

assign_stmt: ID LSB ID RSB ASSIGN ID LSB ID RSB SUB INT_NUM SEMI;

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
