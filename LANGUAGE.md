# Bhasa language reference

Bhasa is a small scripting language similar to **Lox** from [*Crafting Interpreters*](https://craftinginterpreters.com/). This document describes what the current interpreter supports: variables, functions, control flow, and expressions.

---

## Comments

Line comments start with `//` and run to the end of the line.

```bhasa
// This is a comment
print "hi"; // trailing comment
```

---

## Literals

| Kind    | Examples                          |
|---------|-----------------------------------|
| Number  | `0`, `42`, `3.14`                 |
| String  | `"hello"`, `"line\n"` (no escapes beyond normal string handling) |
| Boolean | `true`, `false`                   |
| Nil     | `nil`                             |

Strings are delimited by double quotes (`"`).

---

## Identifiers and keywords

Identifiers start with a letter or `_`, then letters, digits, or `_`.

**Keywords** (reserved):

`and`, `class`, `else`, `false`, `for`, `fun`, `if`, `nil`, `or`, `print`, `return`, `super`, `this`, `true`, `var`, `while`

> **Note:** `class`, `super`, and `this` are reserved by the lexer but **classes are not implemented yet**—using them as statements may not work as in full Lox.

---

## Variables

Declare with `var`. You may assign an initializer with `=`; otherwise the value is `nil`.

```bhasa
var x;
var y = 10;
x = y + 1;
```

Assignment is an expression only in the usual places (see parser); top-level assignment uses `=` on an existing variable name.

---

## Operators (expressions)

**Arithmetic:** `+`, `-`, `*`, `/`  
`+` also concatenates if one operand is a string.

**Comparison:** `<`, `<=`, `>`, `>=`, `==`, `!=`

**Logical:** `and`, `or` (short-circuit)

**Unary:** `!`, `-`

**Grouping:** `( … )`

**Precedence (high → low):** unary (`!`, `-`) → factor (`*`, `/`) → term (`+`, `-`) → comparison → equality → `and` → `or` → assignment (`=`).

**Function call:** `callee(arg1, arg2)` — call precedence after primary/postfix.

---

## Statements

Program = list of declarations.

**Declaration** (top level or inside blocks):

- `var` declaration  
- `fun` declaration  
- statement  

**Statement:**

| Form | Syntax |
|------|--------|
| Expression | `expr;` |
| Print | `print expr;` |
| Block | `{` declaration* `}` |
| If | `if ( expr ) statement` [ `else` statement ] |
| While | `while ( expr ) statement` |
| For | `for ( forInit? ; expr? ; expr? ) statement` where `forInit` is `var` decl, expression stmt, or `;` |
| Return | `return` [ expr ] `;` |

**Functions**

```bhasa
fun name(param1, param2, param3) {
  // body: declarations + statements
  return expr;
}
```

- Nested functions are allowed (closures capture outer variables).
- Arguments are evaluated left-to-right; parameters are bound in a new scope.

---

## Built-ins

The interpreter defines at least:

- **`clock`** — native function, arity `0`, returns seconds since epoch as a number (see `Interpreter.java`).

---

## Example program

```bhasa
fun greet(name) {
  print "Hello, " + name;
}

var x = 2;
if (x > 1) {
  greet("Bhasa");
}

fun counter() {
  var n = 3;
  while (n > 0) {
    print n;
    n = n - 1;
  }
}

counter();
```

---

## Grammar (informal EBNF)

This is a concise picture of the parser structure, not a formal specification.

```txt
program        → declaration* EOF ;

declaration    → funDecl
               | varDecl
               | statement ;

funDecl        → "fun" IDENTIFIER "(" parameters? ")" block ;
parameters     → IDENTIFIER ( "," IDENTIFIER )* ;

varDecl        → "var" IDENTIFIER ( "=" expression )? ";" ;

statement      → exprStmt
               | printStmt
               | block
               | ifStmt
               | whileStmt
               | forStmt
               | returnStmt ;

exprStmt       → expression ";" ;
printStmt      → "print" expression ";" ;
block          → "{" declaration* "}" ;
ifStmt         → "if" "(" expression ")" statement ( "else" statement )? ;
whileStmt      → "while" "(" expression ")" statement ;
forStmt        → "for" "(" forClause ")" statement ;
forClause      → ( varDecl | exprStmt | ";" )
                 ( expression )? ";"
                 ( expression )? ;
returnStmt     → "return" ( expression )? ";" ;

expression     → assignment ;
assignment     → IDENTIFIER "=" assignment | logic_or ;
logic_or       → logic_and ( "or" logic_and )* ;
logic_and      → equality ( "and" equality )* ;
equality       → comparison ( ( "!=" | "==" ) comparison )* ;
comparison     → term ( ( ">" | ">=" | "<" | "<=" ) term )* ;
term           → factor ( ( "-" | "+" ) factor )* ;
factor         → unary ( ( "/" | "*" ) unary )* ;
unary          → ( "!" | "-" ) unary | call ;
call           → primary ( "(" arguments? ")" )* ;
arguments      → expression ( "," expression )* ;
primary        → "true" | "false" | "nil" | NUMBER | STRING | IDENTIFIER
               | "(" expression ")" ;
```

---

## What is not implemented (yet)

- Classes, instances, `this`, `super`
- Static resolver / compile-time errors for scope (some errors appear at runtime)
- Modules / imports

For implementation milestones, see the main `README.md`.
