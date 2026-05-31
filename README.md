# Bhasa

Bhasa is a small, dynamically typed programming language and tree-walk interpreter written in Java. Its syntax and implementation follow the same broad design as **Lox** from [*Crafting Interpreters*](https://craftinginterpreters.com/) by Robert Nystrom: scan tokens, build an AST, then evaluate with lexical scoping.

For full syntax, grammar, and examples, see **[LANGUAGE.md](LANGUAGE.md)**.

---

## Language features

Bhasa currently supports the following:

| Category | Features |
|----------|----------|
| **Types** | Numbers (including decimals), strings, booleans (`true` / `false`), and `nil` |
| **Variables** | `var` declarations, assignment, lexical scope |
| **Functions** | User-defined functions with parameters, `return`, first-class function values, nested functions, and **closures** |
| **Control flow** | `if` / `else`, `while`, C-style `for` loops |
| **Expressions** | Arithmetic (`+`, `-`, `*`, `/`), string concatenation with `+`, comparisons, equality, logical `and` / `or` (short-circuit), unary `!` and `-`, grouping, function calls |
| **I/O** | `print` statement |
| **Comments** | Line comments with `//` |
| **Built-ins** | `clock()` — returns elapsed seconds since the Unix epoch |

### Example

```bhasa
fun makeAdder(x) {
  fun inner(y) {
    return x + y;
  }
  return inner;
}

var add10 = makeAdder(10);
print add10(7); // 17
```

---

## Bhasa vs. Crafting Interpreters (Lox)

Bhasa is **inspired by** the Lox language and the Java tree-walk interpreter from Part I of *Crafting Interpreters*. It is not a drop-in clone of the full book implementation.

| | **Lox (book)** | **Bhasa (this project)** |
|---|----------------|---------------------------|
| **Language design** | Reference language for teaching interpreters | Same Lox-style syntax and semantics at the current milestone |
| **Implementation** | Step-by-step chapters (scanner → parser → interpreter → resolver → classes → VM) | Java tree-walk interpreter through **functions and closures** |
| **Classes & OOP** | `class`, `this`, `super`, inheritance | Keywords reserved in the lexer; **not implemented yet** |
| **Static analysis** | `Resolver` for scope and `this` binding | **Not implemented** — some errors surface at runtime only |
| **Bytecode VM** | Part II (C stack VM) | **Not implemented** — evaluation is AST tree-walking only |
| **Tooling** | Run via `java` / `javac` in the book’s layout | **`bhasa` CLI**, `install.sh`, and `Makefile` for compile-and-run workflows |
| **Documentation** | Book chapters | `README.md` (overview) + `LANGUAGE.md` (syntax & grammar) |

**In short:** Bhasa shares Lox’s expression grammar, statement forms, and closure model, but stops at the **“Functions + Closures”** milestone from Part I. It adds project-specific CLI tooling and docs rather than continuing through resolver, classes, or the bytecode VM.

### Not yet implemented

- Classes, instances, methods, `this`, `super`
- Resolver (compile-time scope errors, local slot optimization)
- Bytecode compiler and stack VM (Part II)
- Modules / imports

---

## Quick start

**Requirements:** JDK with `java` and `javac` on `PATH`.

### Install the `bhasa` command (recommended)

```bash
cd /path/to/Bhasa
chmod +x install.sh bin/bhasa
./install.sh
source ~/.zshenv 2>/dev/null; source ~/.zshrc && source ~/.zprofile
```

Then from any directory:

```bash
bhasa /path/to/Bhasa/example.bhasa
bhasa              # interactive REPL
bhasa --help
```

On Apple Silicon with Homebrew, `install.sh` also links `bhasa` into `/opt/homebrew/bin`, which is often already on `PATH`.

### Run without installing

```bash
cd /path/to/Bhasa
make demo                    # compile + run example.bhasa
./bin/bhasa example.bhasa    # same, via launcher
```

### Troubleshooting: `command not found: bhasa`

```bash
./bin/bhasa example.bhasa                              # always works from repo root
cd /path/to/Bhasa && ./install.sh                      # re-run install
export PATH="$HOME/.local/bin:$PATH"                    # this session only
source ~/.zshenv 2>/dev/null; source ~/.zshrc          # reload shell config
```

---

## Project layout

```
Bhasa/
├── com/fisk/bhasa/     Java interpreter (scanner, parser, AST, runtime)
├── bin/bhasa           Shell launcher (auto-compile + run)
├── install.sh          Install `bhasa` onto PATH
├── example.bhasa       Sample program
├── LANGUAGE.md         Language reference & grammar
└── Makefile            make demo | compile | install | clean
```

---

## Implementation status

The interpreter pipeline is **scan → parse → interpret**:

- **Scanner** — tokenizes source (keywords, literals, operators, `//` comments)
- **Parser** — builds `Expr` / `Stmt` AST nodes
- **Interpreter** — tree-walk evaluation with `Environment` for lexical scopes and `BhasaFunction` for user-defined callables

Exit codes follow common interpreter conventions: `64` usage error, `65` compile error, `70` runtime error.

---

## References

- [Crafting Interpreters](https://craftinginterpreters.com/) — Robert Nystrom
- [LANGUAGE.md](LANGUAGE.md) — Bhasa syntax, operators, statements, and informal EBNF grammar
