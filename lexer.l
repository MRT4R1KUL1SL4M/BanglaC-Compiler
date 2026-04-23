%{
#include "parser.tab.h"
#include <stdio.h>
%}

%%

"dhori"             { return DHORI; }
"jodi"              { return JODI; }
"othoba_jodi"       { return OTHOBA_JODI; }
"othoba"            { return OTHOBA; }
"dekhao"            { return DEKHAO; }

[0-9]+\.[0-9]+      { return FLOAT_NUM; }
[0-9]+              { return NUM; }

\'[^\']\'           { return CHAR_LIT; }
\"[^\"]*\"          { return STRING_LIT; }

[a-zA-Z_][a-zA-Z0-9_]*   { return ID; }

">="                { return GE; }
"<="                { return LE; }
"=="                { return EQ; }
"!="                { return NEQ; }

">"                 { return '>'; }
"<"                 { return '<'; }

"="                 { return '='; }
":"                 { return ':'; }
";"                 { return ';'; }
"("                 { return '('; }
")"                 { return ')'; }

"+"                 { return '+'; }
"-"                 { return '-'; }
"*"                 { return '*'; }
"/"                 { return '/'; }

[ \t\r\n]+          { }

. {
    printf("Invalid character: %s\n", yytext);
    return 0;
}

%%

int yywrap()
{
    return 1;
}