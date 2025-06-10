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
	const maxAltura = 18
	const minAltura = 3
	const maxAncho = 18
	const minAncho = 1
	// Verifica que este dentro del limite establecido
	method dentroDelLimite(position) = (((position.x() >= minAncho) && (position.x() <= maxAncho)) && (position.y() >= minAltura)) && (position.y() <= maxAltura)
}

object arriba {
	method siguiente(position) = position.up(1)	// Movimiento de 1 unidad

	method sigDoble(position) = position.up(2) 	// Movimiento de 2 unidades
	
	method orientacion() = "arriba"		// Devuelve string para sprites
}

object abajo {
	method siguiente(position) = position.down(1)

	method sigDoble(position) = position.down(2)
	
	method orientacion() = "abajo"
}

object derecha {
	method siguiente(position) = position.right(1)

	method sigDoble(position) = position.right(2)
	
	method orientacion() = "derecha"
}

object izquierda {
	method siguiente(position) = position.left(1)

	method sigDoble(position) = position.left(2)
	
	method orientacion() = "izquierda"
}