import config.*
// Movimiento, inventario, interacciones
import wollok.game.*
import colisiones.*
import utensilios.*
import niveles.*

object chef1 {
    var property position = game.at(1,1)
    var property orientacion = null
    var property agarrando = null 
    var property image = "character_recortado_1.png"

    method irA(direccion){
        const nuevaPosicion = direccion.siguiente(position)
        if(!celdasOcupadas.estaOcupada(nuevaPosicion) and zonaValida.dentroDelLimite(nuevaPosicion)){
            position = nuevaPosicion
            //image = "chef_base_" + direccion.orientacion() +".png"
            orientacion = direccion.orientacion()
        }
    }

    method cortar() {
        const ingrediente = ingredientes.listaIngredientes().findOrElse({vegetal => position.distance(vegetal.position()) <= 1},{null}) //El findOrElse en lugar de solo find se utiliza para evitar el mensaje de error cuando no encuentra algo en la terminal
        if (ingrediente != null){
            ingrediente.cortar()
        }
    }

    method agarrar() {
        const ingrediente = ingredientes.listaIngredientes().findOrElse({vegetal => position.distance(vegetal.position()) < 1},{null}) // Se utiliza muebles provisoriamente
        if(ingrediente != null){
            agarrando = ingrediente
            game.removeVisual(ingrediente)
        } else self.sacarItem()
    }

    method soltar() {
            if(posicionesObjetos.islas().any({isla => isla.posicionesReales().any({pos => pos == position.up(2)})})){
                agarrando.position(position.up(2)) 
                game.addVisual(agarrando)
                agarrando = null
            } else{
                agarrando.position(position) 
                game.addVisual(agarrando)
                agarrando = null
            }
    }

    method sacarItem() {
        const caja = posicionesObjetos.cajas().findOrElse({box => position.distance(box.position()) <= 1},{null})
        if(caja != null and caja.interactuable()){
            caja.generar(self)
        }
    }
    method AoS(){if(agarrando == null) self.agarrar() else self.soltar()}
}