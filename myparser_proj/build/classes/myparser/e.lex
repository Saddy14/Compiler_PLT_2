package JLexExample;

import java.io.*;

class JLexExample {
    public static void main(String argv[]) throws java.io.IOException {
		
			//create file object 
			File infile = new File("D://Programming//JLexExample//input.txt"); 
			int ch; 
			StringBuffer strContent = new StringBuffer(""); 
			FileInputStream fin = null; 
			try 
			{
			fin = new FileInputStream(infile); 
			Yylex yy = new Yylex(fin);
			Yytoken t;
			while ((t = yy.yylex()) != null)
				System.out.println(t); 
			fin.close();  
			} 
			catch(FileNotFoundException e) 
			{ 
			System.out.println("File " + infile.getAbsolutePath() +  
			" could not be found on filesystem"); 
			} 
			catch(IOException ioe) 
			{ 
			System.out.println("Exception while reading the file" + 
			ioe); 
			}	
		
        
    }
}

class Yytoken {
    Yytoken(int index, String text) {
        m_index = index;
        m_text = new String(text);
    }

    public int m_index;
    public String m_text;

    public String toString() {
        return "Token #" + m_index + ": " + m_text;
    }
}

%%
%line

NUM = [0-9]
WhiteSpace = [ \t\r\n\f]

%%

"0"|"1"   { return new Yytoken(1, "Digit: " + yytext()); }

"int"     { return new Yytoken(2, "Integer: " + yytext()); }
"str"     { return new Yytoken(3, "String: " + yytext()); }
"pub"     { return new Yytoken(4, "Public: " + yytext()); }
"pri"     { return new Yytoken(5, "Private: " + yytext()); }

"nu"{NUM} { return new Yytoken(6, "Identifier: " + yytext()); }

";"       { return new Yytoken(7, "Semi-colon: " + yytext()); }
"("       { return new Yytoken(8, "lParen: " + yytext()); }
")"       { return new Yytoken(9, "rParen: " + yytext()); }
"="       { return new Yytoken(10, "Assign: " + yytext()); }
","       { return new Yytoken(11, "Comma: " + yytext()); }

"+"|"*"   { return new Yytoken(12, "Operator: " + yytext()); }

"nu<"|"nu>"|"nu="|"nu!" { return new Yytoken(13, "Comparison: " + yytext()); }

"b?"      { return new Yytoken(14, "bStart: " + yytext()); }
"e?"      { return new Yytoken(15, "bEnd: " + yytext()); }
"c?"      { return new Yytoken(16, "Class: " + yytext()); }
"i?"      { return new Yytoken(17, "If: " + yytext()); }
"l?"      { return new Yytoken(18, "Else: " + yytext()); }

"874"     { return new Yytoken(19, "StudCode: " + yytext()); }

{WhiteSpace} { }

. { System.err.println("Illegal Character: " + yytext() + " at line " + yyline); }