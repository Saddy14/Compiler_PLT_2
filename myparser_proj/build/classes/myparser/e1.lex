package myparser;

import java_cup.runtime.*;

%%
%cup
%line

WhiteSpace = [ \t\r\n\f]

%%

"0"            { return new Symbol(sym.LIT_0); }
"1"            { return new Symbol(sym.LIT_1); }

"int"          { return new Symbol(sym.KW_INT); }
"str"          { return new Symbol(sym.KW_STR); }
"pub"          { return new Symbol(sym.KW_PUB); }
"pri"          { return new Symbol(sym.KW_PRI); }

"nu"[0-9]      { return new Symbol(sym.ID, yytext()); }

"nu<"          { return new Symbol(sym.OP_NU_LT); }
"nu>"          { return new Symbol(sym.OP_NU_GT); }
"nu="          { return new Symbol(sym.OP_NU_EQ); }
"nu!"          { return new Symbol(sym.OP_NU_NEQ); }

"b?"           { return new Symbol(sym.B_START); }
"e?"           { return new Symbol(sym.B_END); }
"c?"           { return new Symbol(sym.KW_CLASS); }
"i?"           { return new Symbol(sym.KW_IF); }
"l?"           { return new Symbol(sym.KW_ELSE); }

";"            { return new Symbol(sym.SEMI); }
"("            { return new Symbol(sym.LPAREN); }
")"            { return new Symbol(sym.RPAREN); }
"="            { return new Symbol(sym.ASSIGN); }
","            { return new Symbol(sym.COMMA); }

"+"            { return new Symbol(sym.OP_PLUS); }
"*"            { return new Symbol(sym.OP_TIMES); }

"874"          { return new Symbol(sym.CODE_LIT, yytext()); }

{WhiteSpace}   { /* ignore */ }

.              { System.err.println("Illegal character: " + yytext() + " at line " + (yyline+1)); }