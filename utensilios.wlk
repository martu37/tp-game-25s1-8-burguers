// Sartén, tabla, plato, mostrador
import wollok.game.*
import colisiones.*
import ingredientes.*
import pruebas.*


class Cajas {
    var property position 
    var property image = "box.png"

    method generar(personaje) {
        const pan = new Listos(nombre = "pan", position = personaje.position(), image="hamburguesa.png")
        game.addVisual(pan)
        pan.agregarse()
    }
}
object isla {
    var property position = game.at(8, 10)
    var property image = "prueba-isla-3.png"
}
/*object hornalla {
    var property position = game.at(9, 10)
    var property image = "cocina3-grande.png"
    
}*/

object tablaCortar {
    method position() = game.at(8, 11) 
    method image() = "prueba-tabla-corte-4.png"
}

object posicionesMuebles {
    const property muebles = [isla]

    method inicializar() {
        muebles.forEach({objeto => celdasOcupadas.ocupar(objeto.position())})
    }
}