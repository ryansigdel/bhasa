package com.fisk.bhasa;

/**
 * I am the control-flow signal used to unwind function returns.
 */
class Return extends RuntimeException {
  final Object value;

  Return(Object value) {
    super(null, null, false, false);
    this.value = value;
  }
}
