%option noyywrap

%{
    #include <stdio.h>
%}

letter      [a-zA-Z]
digit       [0-9]
delim       [ \t\n]
under       [_]
include_kw    "#include"
header_file   "<"{letter}({letter}|{digit}|\.)*">"



%%
{include_kw}+{header_file}  { printf("%s --> INCLUDE\n", yytext); }
"int"           { printf("%s --> INT_TYPE\n", yytext); }
"char"         { printf("%s --> CHAR_TYPE\n", yytext); }
"if"            { printf("%s --> IF\n", yytext); }
"else"            { printf("%s --> ELSE\n", yytext); }
"case"            { printf("%s --> CASE\n", yytext); }
"printf"        { printf("%s --> PRINTF\n", yytext); }
"scanf"        { printf("%s --> SCANF\n", yytext); }
"return"        { printf("%s --> RETURN\n", yytext); }
"main"        { printf("%s --> MAIN\n", yytext); }
"break"        { printf("%s --> BREAK\n", yytext); }
"default"        { printf("%s --> DEFAULT\n", yytext); }

":"            { printf("%s --> COLON\n", yytext); }
","            { printf("%s --> COMA\n", yytext); }
"+"             { printf("%s --> ADD\n", yytext); }
"-"             { printf("%s --> SUB\n", yytext); }
"*"             { printf("%s --> MUL\n", yytext); }
"/"             { printf("%s --> DIV\n", yytext); }
"="             { printf("%s --> ASSIGN\n", yytext); }
"!="            { printf("%s --> NOT_E\n", yytext); }
"&"            { printf("%s --> AND\n", yytext); }
"'"            { printf("%s --> SINGLE_QUOTE\n", yytext); }

"("             { printf("%s --> LP\n", yytext); }
")"             { printf("%s --> RP\n", yytext); }
"{"             { printf("%s --> LCB\n", yytext); }
"}"             { printf("%s --> RCB\n", yytext); }
";"             { printf("%s --> SEMI\n", yytext); }
 


\".*?\"         { printf("%s --> STRING_LITERAL\n", yytext); }
{digit}*\.{digit}+   { printf("%s --> FLOAT_NUM\n", yytext); }
{digit}+         { printf("%s --> INT_NUM\n", yytext); }
({under}|{letter})({under}|{letter}|{digit})* { printf("%s --> ID\n", yytext); }
{delim}         {}

.               { printf("%s --> UNKNOWN\n", yytext); }

%%


