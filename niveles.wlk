// Plantilla con metas y tiempo común (?
import pruebas.*
import wollok.game.*
import chef.*
import config.*
import utensilios.*
import ingredientes.*


object nivelPrueba {
    method iniciar(){
        config.configurarTeclas()
        game.addVisual(isla)
        game.addVisual(tablaCortar)
        game.addVisual(chef1)
        game.addVisual(tomate)
        posicionesMuebles.inicializar()
        //game.addVisual(pan)
        
    }

    method inicializar() {
        const cajaPan = new Cajas(position = game.at(6, 6))
        game.addVisual(cajaPan)
        posicionesMuebles.muebles().add(cajaPan)
    }
}
