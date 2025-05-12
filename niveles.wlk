import pruebas.*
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
        game.addVisual(tomate)
        posicionesMuebles.inicializar()
    }
}

//game.addVisual(hornalla)