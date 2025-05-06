object celdasOcupadas {
    var property posiciones = []

    method ocupar(posicion) {
        posiciones.add(posicion)
    }

    method desocupar(posicion) {
        posiciones.remove(posicion) 
    }

    method estaOcupada(posicion) {
        return posiciones.contains(posicion)
    }
}

class BloqueInvisible {
  var property position
}

object zonaValida {
	const maxAltura = 17
	const minAltura = 0
	const maxAncho = 17
	const minAncho = 0
	
	method dentroDelLimite(position) = (((position.x() >= minAncho) && (position.x() <= maxAncho)) && (position.y() >= minAltura)) && (position.y() <= maxAltura)
}

object arriba {
	method siguiente(position) = position.up(1)
	
	method orientacion() = "atras"
}

object abajo {
	method siguiente(position) = position.down(1)
	
	method orientacion() = "frente"
}

object derecha {
	method siguiente(position) = position.right(1)
	
	method orientacion() = "derecha"
}

object izquierda {
	method siguiente(position) = position.left(1)
	
	method orientacion() = "izquierda"
}