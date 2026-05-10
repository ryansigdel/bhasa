package com.fisk.bhasa;

/**
 * I represent runtime evaluation failures with token context.
 */
class RuntimeError extends RuntimeException {
  final Token token;

  RuntimeError(Token token, String message) {
    super(message);
    this.token = token;
  }
}
