object knightRider {
	method peso() { return 500 }
	method nivelPeligrosidad() { return 10 }
	method bulto() { return 1 }
	method efectoPorAccidente() {
	}
}

object arenaGranel {
	var peso = 0
  	method peso(_peso) { 
		peso = _peso 
	}

	method peso() {
	  return peso
	}

	method bulto() { return 1 }

	method nivelPeligrosidad() { return 1 }

	method efectoPorAccidente() {
	 	peso = peso + 20
	}
}

object bumblebee {
	var modoAuto = true

	method cambiarModo() {
	  modoAuto = not(modoAuto)
	}

	method modoAuto() {
	  return modoAuto
	}

	method bulto() { return 2 }

	method peso() { return 800 }

	method nivelPeligrosidad() { 
		if (modoAuto) {
			return 15
		} 
		else {
			return 30
		}
	}

	method efectoPorAccidente() {
	 	self.cambiarModo()
	}
}

object paqueteLadrillos {
	var cantLadrillos = 1

	method cantLadrillos(_cantLadrillos) {
	  cantLadrillos = _cantLadrillos
	}

	method cantLadrillos() {
	  return cantLadrillos
	}

	method peso() {
	  return cantLadrillos * 2
	}

	method nivelPeligrosidad() { return 2 }

	method bulto() {
	  if (cantLadrillos > 300) {
		return 3
	  } else if (cantLadrillos > 100) {
		return 2
	  } else {
		return 1
	  }
	}

	method efectoPorAccidente() {
	 	if (cantLadrillos <= 12) {
			cantLadrillos = 0
		} else {
			cantLadrillos = cantLadrillos -12
		}
	}
}

object bateriaAntiaerea {
	var contieneMisiles = false

	method contieneMisiles() {
	  return contieneMisiles
	}

	method cargarMisiles() {
	  contieneMisiles = true
	}

	method descargarMisiles() {
	  contieneMisiles = false
	}

	method peso() {
	  if (contieneMisiles) {
		return 300
	  }
	  else {
		return 200
	  }
	}

	method nivelPeligrosidad() {
	  if (contieneMisiles) {
		return 100
	  }
	  else {
		return 0
	  }
	}

	method bulto() {
	  if (contieneMisiles) {
		return 2
	  } else {
		return 1
	  }
	}

	method efectoPorAccidente() {
	 	if (contieneMisiles) {
			self.descargarMisiles()
		}
	}
}

object residuosRadiactivos {
  	var peso = 0

  	method peso(_peso) { 
		peso = _peso 
	}

	method peso() {
	  return peso
	}

	method bulto() { return 1 }

	method nivelPeligrosidad() { return 200 }

	method efectoPorAccidente() {
	 	peso = peso + 15 
	}
}

object contenedorPortuario {
  	const cosas = #{}
  	const peso = 100
	const peligrosidad = 0

	method cargar(unaCosa) {
		self.verificarCarga(unaCosa)
		cosas.add(unaCosa)
	}

	method descargar(unaCosa) {
		self.verificarDescarga(unaCosa)
		cosas.remove(unaCosa)
	}

	method verificarCarga(unaCosa) {
	  if (cosas.contains(unaCosa)) {
		self.error("No se puede cargar algo que ya esta cargado") 
	  }
	}

	method verificarDescarga(unaCosa) {
	  if (not(cosas.contains(unaCosa))) {
		self.error("No se puede descargar algo que no esta cargado") 
	  }
	}

	method cosas() {
	  return cosas
	}

	method peso() {
		if (cosas.size() > 0) {
	 		return peso + cosas.sum({cosa => cosa.peso()})
		}
		else {
			return peso
	  	}
	}

	method nivelPeligrosidad() {
	  if (cosas.size() > 0) {
		return cosas.max({cosa => cosa.nivelPeligrosidad()}).nivelPeligrosidad()
	  }
	  else {
		return peligrosidad
	  }
	}

	method bulto() {
	  return (1 + cosas.sum({cosa => cosa.bulto()}))
	}

	method efectoPorAccidente() {
	  cosas.forEach({cosa => cosa.efectoPorAccidente()})
	}
}

object embalajeDeSeguridad {
	var cosaQueCubre = null

	method cosaQueCubre(_cosaQueCubre) {
	  cosaQueCubre = _cosaQueCubre
	}

	method peso() {
	  return cosaQueCubre.peso()
	}

	method nivelPeligrosidad() {
	  return cosaQueCubre.nivelPeligrosidad() / 2
	}

	method bulto() {
	  return 2
	}	

	method efectoPorAccidente() {
	  
	}
}