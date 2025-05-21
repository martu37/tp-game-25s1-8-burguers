// Sartén, tabla, plato, mostrador
import wollok.game.*
import colisiones.*
import ingredientes.*

class Cajas {
    const property position
    var ingrediente = null
    

    method agregarse() {
        celdasOcupadas.ocupar(position)
    }

    method generar(personaje) {
        game.addVisual(ingrediente)
        ingrediente.agregarse()
    }
}

class CajaPan inherits Cajas {
    var property image = "box.png"

    override method generar(personaje){
        ingrediente = new Pan(nombre = "pan", position = personaje.position(), image="hamburguesa.png")
        super(personaje)
    }
   
}

class Islas {
    var property position
    const property posicionesReales = [position.up(1),position.up(1).right(1),position.up(1).right(2)] 
    
    method image() = "prueba-isla-4.png"

    method agregarse() {
        celdasOcupadas.ocupar(position)
        celdasOcupadas.ocupar(position.up(1))
        celdasOcupadas.ocupar(position.up(1).right(1))
        celdasOcupadas.ocupar(position.right(1))
        celdasOcupadas.ocupar(position.up(1).right(2))
        celdasOcupadas.ocupar(position.right(2))
    }
}
class IslasConTabla inherits Islas{
    override method image() = "prueba-isla-tabla-1.png"
}

