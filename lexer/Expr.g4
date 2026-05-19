grammar Expr;

// --- Parser Rules ---
prog:   expr EOF ;
expr:   expr ('*'|'/') expr
    |   expr ('+'|'-') expr
    |   INT
    |   '(' expr ')'
    ;

// --- Lexer Rules ---
// These define the actual tokens for lexical analysis
MUL : '*' ;
DIV : '/' ;
ADD : '+' ;
SUB : '-' ;
LPAREN : '(' ;
RPAREN : ')' ;
INT : [0-9]+ ;
WS  : [ \t\r\n]+ -> skip ; // Skip whitespace