import wollok.game.*
import chef.*
import config.*
object nivelPrueba {
    method iniciar(){
        game.addVisual(chef1)
        config.configurarTeclas()
    }
}