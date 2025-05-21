// Sartén, tabla, plato, mostrador
import wollok.game.*
import colisiones.*
import ingredientes.*



class Cajas {
    var property position 
    var property image = "box.png"
    const property interactuable = true

    method generar(personaje) {
        const pan = new Pan(nombre = "pan", position = personaje.position(), image="hamburguesa.png")
        game.addVisual(pan)
        pan.agregarse()
    }

    method agregarse() {
        celdasOcupadas.ocupar(position)
    }
}

class Islas {
    var property position
    const property interactuable = false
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

object posicionesObjetos {
    const property islas = []
    const property cajas = []

    method inicializar() {
        islas.forEach({objeto => objeto.agregarse()})
        cajas.forEach({objeto => objeto.agregarse()})
    }

}