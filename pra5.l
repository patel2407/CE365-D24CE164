%option noyywrap

%{
#include<stdio.h>
#include<string.h>

int line = 1;
int error_printed = 0;

char symtab[200][50];
int symcount = 0;

void addSymbol(char *s)
{
    int i;
    for(i=0;i<symcount;i++)
    {
        if(strcmp(symtab[i],s)==0)
            return;
    }

    if(strcmp(s,"main")!=0)
    {
        strcpy(symtab[symcount],s);
        symcount++;
    }
}
%}

/* -------- DEFINITIONS -------- */

DIGIT      [0-9]
LETTER     [a-zA-Z]
ID         {LETTER}({LETTER}|{DIGIT})*
NUMBER     {DIGIT}+
CHARCONST  \'[^\']\'
STRING     \"[^\"]*\"
KEYWORD    int|float|double|char|long|short|void|if|else|for|while|return|scanf
PUNC       [;,(){}]
OP         [+\-*/=]
SCOMMENT   "//".*
MCOMMENT   "/*"([^*]|\*+[^*/])*\*+"/"
WS         [ \t]+
NL         \n

%%

{WS}        ;

{NL}        { line++; }

{SCOMMENT}  ;

{MCOMMENT}  ;

{KEYWORD}   { printf("Keyword: %s\n",yytext); }

{ID}        { printf("Identifier: %s\n",yytext); addSymbol(yytext); }

{NUMBER}    { printf("Constant: %s\n",yytext); }

{CHARCONST} { printf("Constant: %s\n",yytext); }

{STRING}    { printf("String: %s\n",yytext); }

{OP}        { printf("Operator: %s\n",yytext); }

{PUNC}      { printf("Punctuation: %s\n",yytext); }


[0-9]+[a-zA-Z]+ {
    if(error_printed==0)
    {
        printf("\nLEXICAL ERRORS\n");
        error_printed=1;
    }
    printf("Line %d : %s invalid lexeme\n",line,yytext);
}

. ;

%%

int main()
{
    printf("TOKENS\n\n");

    yylex();

    printf("\nSYMBOL TABLE ENTRIES\n");
    int i;
    for(i=0;i<symcount;i++)
        printf("%d) %s\n",i+1,symtab[i]);

    return 0;
}