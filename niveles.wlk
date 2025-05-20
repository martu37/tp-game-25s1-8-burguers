import wollok.game.*
import chef.*
import config.*
import utensilios.*

object nivelPrueba {
    method iniciar(){
        
        config.configurarTeclas()
        game.addVisual(isla)
        game.addVisual(tablaCortar)
        game.addVisual(chef1)
        posicionesMuebles.inicializar()
    }

    method inicializar() {
        const cajaPan = new Cajas(position = game.at(5,5))
        game.addVisual(cajaPan)
        posicionesMuebles.muebles().add(cajaPan)
    }
}

//game.addVisual(hornalla)
