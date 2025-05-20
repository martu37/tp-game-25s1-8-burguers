import wollok.game.*
import chef.*
import config.*
import utensilios.*

object nivelPrueba {
    method iniciar(){
        
        game.addVisual(chef1)
        config.configurarTeclas()
        game.addVisual(isla)
        game.addVisual(tablaCortar)
        posicionesMuebles.inicializar()
    }
}

//game.addVisual(hornalla)
