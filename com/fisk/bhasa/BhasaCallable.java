package com.fisk.bhasa;

import java.util.List;

/**
 * I define how callables expose arity and invocation behavior.
 */
interface BhasaCallable {
  int arity();

  Object call(Interpreter interpreter, List<Object> arguments);
}
