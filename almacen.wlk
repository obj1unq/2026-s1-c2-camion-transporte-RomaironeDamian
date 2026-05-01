object almacen {
  const cosasAlmacenadas = []

  method cosasAlmacenadas() {
    return cosasAlmacenadas
  }

  method recibirEntrega(cosas) {
    cosasAlmacenadas.addAll(cosas)
  }
}