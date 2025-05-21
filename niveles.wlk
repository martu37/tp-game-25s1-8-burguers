import wollok.game.*
import chef.*
import config.*
import utensilios.*

object nivelPrueba {
    method iniciar(){
        
        config.configurarTeclas()
        game.addVisual(chef1)
        posicionesMuebles.inicializar()
    }

    method inicializar() {
        const mesa1 = new Islas(position = game.at(8, 11))
        game.addVisual(mesa1)
        posicionesMuebles.muebles().add(mesa1)
        const tabla1 = new IslasConTabla(position = game.at(5,11))
        game.addVisual(tabla1)
        posicionesMuebles.muebles().add(tabla1)
        //Fin islas
        const cajaPan = new Cajas(position = game.at(5,5))
        game.addVisual(cajaPan)
        posicionesMuebles.muebles().add(cajaPan)
    }
}

//game.addVisual(hornalla)
