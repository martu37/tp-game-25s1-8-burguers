import wollok.game.*
import chef.*
import config.*
import utensilios.*

object nivelPrueba {
    method iniciar(){
        
        config.configurarTeclas()
        game.addVisual(chef1)
    }

    method inicializar() {
        const mesa1 = new Islas(position = game.at(8, 11))
        game.addVisual(mesa1)
        listasGlobales.islas().add(mesa1)
        const tabla1 = new IslasConTabla(position = game.at(5,11))
        game.addVisual(tabla1)
        listasGlobales.islas().add(tabla1)
        //Fin islas
        const cajaPan = new CajaPan(position = game.at(5, 5))
        game.addVisual(cajaPan)
        listasGlobales.cajas().add(cajaPan)

        listasGlobales.inicializarColisiones()
    }
}

//game.addVisual(hornalla)
