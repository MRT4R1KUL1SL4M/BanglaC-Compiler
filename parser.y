%{
#include <stdio.h>
#include <stdlib.h>

int yylex();
void yyerror(const char *s);
%}

%token DHORI JODI OTHOBA_JODI OTHOBA DEKHAO
%token ID NUM FLOAT_NUM CHAR_LIT STRING_LIT
%token GE LE EQ NEQ

%left '+' '-'
%left '*' '/'

%%

Program
    : List
    ;

List
    : List Stmt
    | Stmt
    ;

Stmt
    : SimpleStmt
    | IFELSE
    ;

SimpleStmt
    : VDecl ';'
    | VAsgn ';'
    | PrintStmt ';'
    ;

VDecl
    : DHORI ID
    | DHORI ID '=' Expr
    ;

VAsgn
    : ID '=' Expr
    ;

PrintStmt
    : DEKHAO '(' Expr ')'
    ;

IFELSE
    : JODI '(' Condition ')' ':' SimpleStmt ElsePart
    ;

ElsePart
    : OTHOBA_JODI '(' Condition ')' ':' SimpleStmt ElsePart
    | OTHOBA ':' SimpleStmt
    |
    ;

Condition
    : Expr '>' Expr
    | Expr '<' Expr
    | Expr GE Expr
    | Expr LE Expr
    | Expr EQ Expr
    | Expr NEQ Expr
    ;

Expr
    : Expr '+' Expr
    | Expr '-' Expr
    | Expr '*' Expr
    | Expr '/' Expr
    | Value
    ;

Value
    : ID
    | NUM
    | FLOAT_NUM
    | CHAR_LIT
    | STRING_LIT
    ;

%%

int main()
{
    printf("Enter your BanglaC code:\n");
    if (yyparse() == 0)
        printf("\nValid Syntax\n");
    return 0;
}

void yyerror(const char *s)
{
    printf("\nSyntax Error\n");
}