<<<<<<< HEAD
=======
// Sartén, tabla, plato, mostrador
>>>>>>> rama-martu
import wollok.game.*
import colisiones.*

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