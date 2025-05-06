import wollok.game.*
import colisiones.*
object hornalla {
    var property position = game.at(9, 10)
    var property image = "isla3.png"
    
}

object posicionesMuebles {
    const property muebles = [hornalla]

    method inicializar() {
        muebles.forEach({objeto => celdasOcupadas.ocupar(objeto.position())})
    }
}