object ruta9 {
    var nivelPeligrosidad = 20

    method nivelPeligrosidad(_nivelPeligrosidad) {
      nivelPeligrosidad = _nivelPeligrosidad
    }

    method validarViaje(transporte) {
	  if (not(transporte.puedeCircularEnRuta(nivelPeligrosidad))) {
        self.error("No se puede circular por este camino")
      }
	}
}

object caminoVecinal {
    var pesoAceptable = 2000

    method pesoAceptable(_pesoAceptable) {
       pesoAceptable = _pesoAceptable
    }

    method validarViaje(transporte) {
        if (transporte.pesoTotal() > pesoAceptable) {
            self.error("No se puede circular por este camino, el peso es mayor al aceptable")
        }
    }
}