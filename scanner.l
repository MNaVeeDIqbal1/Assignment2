%{
#include <stdio.h>
int line_number = 1;
%}

%%
Bloom	{printf("Line %d: True -> %s\n", line_number, yytext);}
Decay {printf("Line %d: Flase-> %s\n", line_number, yytext);}

Wind[^\n]*	{ printf("Line %d: COMMENT -> %s\n", line_number, yytext); }
Seed|Root|leaf|branch|else-branch|grow|flow|absorb|earth|Sun|Wind	{ printf("Line %d: KEYWORD -> %s\n", line_number, yytext); }

[0-9]+	{ printf("Line %d: INT -> %s\n", line_number, yytext); }
[0-9]+\.[0-9]+	{ printf("Line %d: FLOAT -> %s\n", line_number, yytext); }
[0-9]+(\.[0-9]+)?[eE][+-]?[0-9]+	{ printf("Line %d: EXPONENTIAL -> %s\n", line_number, yytext); }

\"([^\"\\]|\\.)*\"	{ printf("Line %d: STRING -> %s\n", line_number, yytext); }
\'([^\'\\]|\\.)\'	{ printf("Line %d: CHAR -> %s\n", line_number, yytext); }

\+	{ printf("Line %d: OP_PLUS -> %s\n", line_number, yytext); }
[-]	{ printf("Line %d: OP_MINUS -> %s\n", line_number, yytext); }
sprout|=	{ printf("Line %d: OP_ASSIGN -> sprout\n", line_number); }
balance|==	{ printf("Line %d: OP_EQUAL -> balance\n", line_number); }
\*	{ printf("Line %d: OP_MULT -> Multiply\n", line_number); }
\/	{ printf("Line %d: OP_DIV -> Divide\n", line_number); }

\{	{ printf("Line %d: LBRACE -> {\n", line_number); }
\}	{ printf("Line %d: RBRACE -> }\n", line_number); }
\(	{ printf("Line %d: LPAREN -> (\n", line_number); }
\)	{ printf("Line %d: RPAREN -> )\n", line_number); }
\,	{ printf("Line %d: COMMA -> ,\n", line_number); }
\;	{ printf("Line %d: SEMICOLON -> ;\n", line_number); }

[A-Za-z][A-Za-z0-9_]*	{ printf("Line %d: IDENTIFIER -> %s\n", line_number, yytext); }

[ \t]+	{ /* ignore whitespace */ }
\n	{ line_number++; }
.	{ printf("Line %d: ERROR -> %s\n", line_number, yytext); }
%%

int main() {
    yylex();
    return 0;
}
