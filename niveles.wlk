<<<<<<< HEAD
import pruebas.*
=======
// Plantilla con metas y tiempo común (?
>>>>>>> rama-martu
import wollok.game.*
import chef.*
import config.*
import utensilios.*

<<<<<<< HEAD

=======
>>>>>>> rama-martu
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

<<<<<<< HEAD
//game.addVisual(hornalla)
=======
object tomate {
    var property image = "morron_rojo.png"
    var property position = game.at(5, 5)
    var property estado = entero

    method cortar() {
        estado = cortado
        image = "morron_amarillo.png"
    }
}

object vegetales {
    var property listaVegetales = [tomate]
}
object entero {}

object cortado {}
>>>>>>> rama-martu
