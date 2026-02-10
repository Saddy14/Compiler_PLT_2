# Generated Compiler using JLex & Java Cup
- Generate Lexical Analyzer using JLex (Using Revised Grammar from [Compiler Program Using VB. Net](https://github.com/Saddy14/Compiler_PLT))

- Generate Syntax Analyzer using Java Cup
- Integrate JLex and Java Cup along with adding intermediate code generation
- IDE: Apache Netbeans

## Program Screenshots
### Valid Sample Programs
![valid program 1](pics/image.png)
![valid program 2](pics/image-1.png)
![valid program 3](pics/image-2.png)

### Invalid Sample Programs
![invalid program 1](pics/image-3.png)
![invalid program 2](pics/image-4.png)

## Comparision between Generated Compiler & [Compiler Program Using VB. Net](https://github.com/Saddy14/Compiler_PLT)

**Advantages:**
> Assignment – 1
- Visual Feedback: It produced a GUI with a TreeView, making it very easy to see the hierarchy of the code (e.g., Program -> Class -> Method).
- Visualization: The XML output (<program> ... </program>) clearly showed when the parser entered and exited a rule.
- Control: Total we wrote every line of the parser (parse_program, parse_class), there is total control over exactly where and how errors were displayed.

> Assignment – 2
- Scalability: Adding a new feature is as simple as adding one line to the .cup file
- Intermediate Code Generation
- Efficiency: Using JLex/CUP is much faster for large grammars. You define the grammar in BNF format and CUP handles the complex logic of parsing it.

**Disadvantages:**
> Assignment – 1
- No Code Generation: It stopped at Syntax. It checked if the code was correct but didn't translate it into semantics
- Manual Lexing: Had to manually track characters and states to find tokens, which is error prone.
> Assignment – 2
- No Visual Interface: It runs in the console

## Sample Programs
### Valid
- 874 b? c? nu0 int nu2; e?  e?
- 874 b? c? nu4 str nu5; pub int nu6 ( nu7 ) b? nu8 = 0; e? e?  e?
- 874 b? c? nu2 e? c? nu4 pri int nu6 ( nu9 ) b? i? ( 0 nu< 1 ) nu1 = 1; e?  e? e?  e?

### Invalid
- 874 b? c? nu7 pub str nu0 ( nu9 ) b? 1 * 0 + 1 e? e? e?
- 874 b? c? nu2 pri int nu8 ( nu3) b? 1 0 * 1 + 1 * 0 e? e? e?

## Grammar 
- program → student_code b? classes e?
- class → c? identifier member_decls e?
- member_decls → variable_decls method_decls
- variable_decl → type identifier;
- method_decl → method_header method_body
- method_header → modifier type identifier ( parameters )
- method_body → b? statements e?
- statement → identifier = expression;
- statement → i? (condition) statements e?
- statement → i? (condition) statements l? statements e?
- condition → expression nu< expression
- condition → expression nu> expression
- condition → expression nu= expression
- condition → expression nu! expression
- digit → 0
- digit → 1
- type → int
- type → str
- modifier → pub
- modifier → pri
- identifier → nu[0-9]
- classes → ε classes’
- classes’ → class classes’ | ε
- variable_decls → ε variable_decls’
- variable_decls’ → variable_decl variable_decls’ | ε
- method_decls → ε method_decls’
- method_decls’ → method_decl method_decls’ | ε
- parameters → identifier parameters’
- parameters’ → , identifier parameters’ | ε
- statements → ε statements’
- statements’ → statement statements’ | ε
- expression → num expression’
- expression’ → + num expression’ | * num expression’ | ε
- num → digit num’
- num’ → digit num’ | ε
- statement → i? ( condition ) statements statement’
- statement’ → e? | l? statements e?
