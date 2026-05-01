import cosas.*

object camion {
	const tara = 1000 

	const cosas = #{}
		
	method cargar(unaCosa) {
		self.verificarCarga(unaCosa)
		cosas.add(unaCosa)
	}

	method descargar(unaCosa) {
		self.verificarDescarga(unaCosa)
		cosas.remove(unaCosa)
	}

	method cosas() {
	  return cosas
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

	method pesoPar() {
	  return cosas.all({cosa => cosa.peso().even()})
	}

	method algunaCargaConPeso(cantPeso) {
	  return cosas.any({cosa => cosa.peso() == cantPeso})
	}

	method excesoDePeso() {
	  return self.pesoTotal() > 2500
	}

	method pesoTotal() {
	  return cosas.sum({cosa => cosa.peso()}) + tara
	}

	method cosaDePeligrosidad(nivelPeligrosidad) {
		if (cosas.any({cosa => cosa.nivelPeligrosidad() == nivelPeligrosidad})) {
			return cosas.find({cosa => cosa.nivelPeligrosidad() == nivelPeligrosidad})
		}
	  	else {
			self.error("No hay cosas con ese nivel de peligrosidad")
		}
	}

	method masPeligrosoQueNivel(nivelPeligrosidad) {
	  return cosas.filter({cosa => cosa.nivelPeligrosidad() > nivelPeligrosidad})
	}

	method masPeligrosoQue(unaCosa) {
	  return cosas.filter({cosa => cosa.nivelPeligrosidad() > unaCosa.nivelPeligrosidad()})
	}

	method puedeCircularEnRuta(nivelPeligrosidad) {
	  return not(self.excesoDePeso()) and not(self.hayCosasMasPeligrosas(nivelPeligrosidad))
	}

	method hayCosasMasPeligrosas(nivelPeligrosidad) {
	  return self.masPeligrosoQueNivel(nivelPeligrosidad).size() > 0
	  
	}

	method pesoEntre(min, max) {
	  return cosas.any({cosa => cosa.peso().between(min, max)})
	}

	method cosaMasPesada() {
		if (cosas.size() > 0) {
			return cosas.max({cosa => cosa.peso()})
		} else {
			self.error("El camion esta vacio")
		}
	}

	method pesoDeCosas() {
	  return cosas.map({cosa => cosa.peso()})
	}

	method totalBulto() {
	  return cosas.sum({cosa => cosa.bulto()})
	}

	method accidentarse() {
		cosas.forEach({cosa => cosa.efectoPorAccidente()})
	}

	method transportar(destino, camino) {
	  camino.validarViaje(self)
	  destino.recibirEntrega(cosas)
	  cosas.removeAll(cosas)
	}
}
