# Bhasa Interpreter (Crafting Interpreters Inspired)

This project now goes beyond token scanning and can execute user-written Bhasa programs, including user-defined functions.

**Language syntax, grammar, variables, and functions:** see **[LANGUAGE.md](LANGUAGE.md)**.

## Ready for your demo (pick one path)

**Requirements:** a **JDK** with `java` and `javac` on your `PATH` (check with `java -version` and `javac -version`).

### A — Global `bhasa` command (recommended for “any terminal”)

From the repo root:

```bash
cd /path/to/Bhasa
chmod +x install.sh bin/bhasa
./install.sh
```

On Apple Silicon Macs with Homebrew, `./install.sh` also puts `bhasa` in **`/opt/homebrew/bin`**, which is already on your `PATH`, so **`bhasa` may work immediately** without `source`. If not, run:

```bash
source ~/.zshenv 2>/dev/null; source ~/.zshrc && source ~/.zprofile
```

Then from **any** directory:

```bash
bhasa /path/to/Bhasa/example.bhasa
bhasa
bhasa --help
```

### B — Stay inside the repo (no install)

```bash
cd /path/to/Bhasa
make demo
```

This compiles the interpreter and runs `example.bhasa`. You can also run `./bin/bhasa example.bhasa` directly.

### `zsh: command not found: bhasa`

Common cause: **`~/.local/bin` was not on your `PATH`** in that terminal (some IDE terminals skip `~/.zshrc`). **Re-run the latest `./install.sh`** — it now also links `bhasa` into **`/opt/homebrew/bin`** (Homebrew) when possible, so the command resolves like any other Homebrew tool.

**Fastest fixes:**

```bash
# From the repo root — always works
./bin/bhasa example.bhasa
```

```bash
# Re-run install (adds Homebrew link + ~/.zshenv PATH)
cd /path/to/Bhasa && ./install.sh
```

```bash
# Load PATH for this terminal only, then run bhasa
export PATH="$HOME/.local/bin:$PATH"
bhasa example.bhasa
```

If you already ran `./install.sh`, reload:

```bash
source ~/.zshenv 2>/dev/null; source ~/.zshrc && source ~/.zprofile
```

---

## Run Bhasa now (command line)

### Install once (demo / any terminal)

From your clone’s root directory (where `install.sh` and `bin/` live), run:

```bash
cd /path/to/Bhasa
chmod +x install.sh
./install.sh
```

`install.sh` checks for `java`/`javac`, compiles the interpreter once, symlinks `bin/bhasa` → `~/.local/bin/bhasa`, and (when writable) **`/opt/homebrew/bin/bhasa`** and **`/usr/local/bin/bhasa`** so `bhasa` is found even when `~/.local/bin` is not on `PATH`. It also adds `~/.local/bin` to your `PATH` in **`~/.zshenv`**, **`~/.zshrc`**, **`~/.zprofile`**, and bash **`~/.bash_profile` / `~/.bashrc`** (each only once).

Then **open a new terminal** (or run `source ~/.zshenv` / the reload line above). After that you can run from **any folder**:

```bash
bhasa /path/to/Bhasa/example.bhasa
bhasa example.bhasa          # if you cd into that folder first
bhasa                        # interactive REPL
```

**Requirements:** a JDK with `javac` and `java` on your `PATH`.

## Run without installing (repo only)

From the clone root:

```bash
cd /path/to/Bhasa
./bin/bhasa example.bhasa
```

Interactive REPL:

```bash
./bin/bhasa
```

Without the launcher (compile once, then run):

```bash
cd /path/to/Bhasa
javac com/fisk/bhasa/*.java
java -cp . com.fisk.bhasa.Bhasa example.bhasa
```

**If you see `command not found: bhasa`:** run `./install.sh` (above), or use **`./bin/bhasa`** from the repo root, or run `export PATH="$PWD/bin:$PATH"` once per terminal.

## What I Added

- I added **[LANGUAGE.md](LANGUAGE.md)** — Bhasa syntax, variables, functions, operators, informal grammar (EBNF), and examples.
- I implemented the AST model using:
  - `Expr.java` for expressions
  - `Stmt.java` for statements
- I implemented parsing with `Parser.java` for:
  - declarations (`fun`, `var`)
  - control flow (`if`, `while`, `for`)
  - statements (`print`, `return`, expression statements, blocks)
  - expression grammar (assignment, logic, arithmetic, grouping, calls)
- I implemented runtime execution with:
  - `Interpreter.java` (tree-walk evaluator)
  - `Environment.java` (lexical scopes)
  - `RuntimeError.java` (runtime exception details)
- I implemented callable function support with:
  - `BhasaCallable.java` (call contract)
  - `BhasaFunction.java` (user-defined functions + closures)
  - `Return.java` (return-unwinding control flow)
- I upgraded `Bhasa.java` to:
  - scan -> parse -> interpret pipeline
  - compile/runtime error reporting behavior similar to Crafting Interpreters
  - proper script exit codes for compile/runtime failures
- I added first-person code documentation comments to core classes.
- I added `bin/bhasa`, a shell launcher that compiles the interpreter when needed and runs `com.fisk.bhasa.Bhasa` so you do not have to type `javac` / `java -cp` for normal use. It resolves its real path so it still finds the repo when symlinked (e.g. after `install.sh`).
- I added `install.sh`, which checks for `java`/`javac`, compiles once, links `bhasa` into `~/.local/bin`, and updates `~/.zshrc` so you can run `bhasa` from any directory after opening a new terminal.
- I added a `Makefile` with `make demo`, `make compile`, `make install`, and `make clean` for quick checks.
- I added a root `.gitignore` for generated `*.class` files.

## Milestone Reached

The interpreter has reached the **“Functions + Closures” milestone** of a Lox-style tree-walk interpreter:

- I can define and call functions with parameters.
- I can return values from functions.
- I support lexical closures (inner functions capture outer variables).
- I support variables, arithmetic, boolean logic, blocks, and control flow.

## Verified Examples

### Function call

```bhasa
fun add(a, b) {
  return a + b;
}

print add(2, 3); // 5
```

### Closure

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

## Current Scope

The current implementation is a solid tree-walk interpreter core. I have not yet implemented class/object features, static resolution optimization (`Resolver`), or bytecode VM architecture.

## How to Run (reference)

- **Global `bhasa` command:** `./install.sh` then `source ~/.zshrc` (see [Ready for your demo](#ready-for-your-demo-pick-one-path)).
- **Quick verify in repo:** `make demo` (runs `example.bhasa` after compile).
- **Repo-only:** `./bin/bhasa your_program.bhasa` — compiles the interpreter when needed.
- **No launcher:** `make compile` or `javac com/fisk/bhasa/*.java` then `java -cp . com.fisk.bhasa.Bhasa your_program.bhasa`.
- **Clean class files:** `make clean`
