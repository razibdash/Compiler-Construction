%option noyywrap

%{
    #include <stdio.h>
%}

letter      [a-zA-Z]
digit       [0-9]
delim       [ \t\n]
under       [_]
comma       [,]

%%

"int"           { printf("%s --> INT_TYPE\n", yytext); }
"float"         { printf("%s --> FLOAT_TYPE\n", yytext); }
"if"            { printf("%s --> IF\n", yytext); }
"else"            { printf("%s --> ELSE\n", yytext); }
"for"           { printf("%s --> FOR\n", yytext); }
"printf"        { printf("%s --> PRINTF\n", yytext); }
"return"        { printf("%s --> RETURN\n", yytext); }
"main"        { printf("%s --> MAIN\n", yytext); }

"++"            { printf("%s --> INC\n", yytext); }
"+"             { printf("%s --> ADD\n", yytext); }
"="             { printf("%s --> ASSIGN\n", yytext); }
">="            { printf("%s --> GE\n", yytext); }
"<="            { printf("%s --> LE\n", yytext); }
">"             { printf("%s --> GT\n", yytext); }
"<"             { printf("%s --> LT\n", yytext); }
"/"             { printf("%s --> DIV\n", yytext); }

"("             { printf("%s --> LP\n", yytext); }
")"             { printf("%s --> RP\n", yytext); }
"{"             { printf("%s --> LCB\n", yytext); }
"}"             { printf("%s --> RCB\n", yytext); }
";"             { printf("%s --> SEMI\n", yytext); }
"["             { printf("%s --> LSB\n", yytext); }  
"]"             { printf("%s --> RSB\n", yytext); }  
{comma}         { printf("%s --> COMMA\n", yytext); }

\".*?\"         { printf("%s --> STRING_LITERAL\n", yytext); }
{digit}*\.{digit}+   { printf("%s --> FLOAT_NUM\n", yytext); }
{digit}+         { printf("%s --> INT_NUM\n", yytext); }
({under}|{letter})({under}|{letter}|{digit})* { printf("%s --> ID\n", yytext); }
{delim}         {}

.               { printf("%s --> UNKNOWN\n", yytext); }

%%

int main()
{
    yylex();
    return 0;
}
