import pruebas.*
import wollok.game.*
import chef.*
import config.*
import utensilios.*


object nivelPrueba {
    method iniciar(){
        game.addVisual(chef1)
        config.configurarTeclas()
        game.addVisual(hornalla)
        game.addVisual(tomate)
        posicionesMuebles.inicializar()
    }
}