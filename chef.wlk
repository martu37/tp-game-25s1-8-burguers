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

    method irA(direccion){ //Se activa al utilizar una tecla de movimiento
        const nuevaPosicion = direccion.siguiente(position) //Las direcciones estan en el archivo colisiones
        if(!celdasOcupadas.estaOcupada(nuevaPosicion) and zonaValida.dentroDelLimite(nuevaPosicion)){ //Las celdas ocupadas estan en el archivo colisiones
            position = nuevaPosicion
            
        }
        //image = "chef_base_" + direccion.orientacion() +".png"
        orientacion = direccion
    }

    method cortar() {
        const ingrediente = listasGlobales.ingredientes().findOrElse({vegetal => position.distance(vegetal.position()) <= 1},{null}) //El findOrElse en lugar de solo find se utiliza para evitar el mensaje de error cuando no encuentra algo en la terminal
        if (ingrediente != null){
            ingrediente.cortar()
        }
    }

    method agarrar() {
        const ingrediente = listasGlobales.ingredientes().findOrElse({vegetal => position.distance(vegetal.position()) < 1},{null}) 
        if(ingrediente != null){
            agarrando = ingrediente
            game.removeVisual(ingrediente)
        } else self.sacarItem()
        
        if(self.hayCaja()){
            self.agarrarDeIsla()
        }
    }

    method soltar() {
            if(listasGlobales.islas().any({isla => isla.posicionesReales().any({pos => pos == orientacion.sigDoble(position)})})){
                agarrando.position(orientacion.sigDoble(position)) 
                game.addVisual(agarrando)
                agarrando = null
            } else{
                agarrando.position(position) 
                game.addVisual(agarrando)
                agarrando = null
            }
    }

    method sacarItem() {
        const caja = listasGlobales.cajas().findOrElse({box => position.distance(box.position()) <= 1},{null})
        if(caja != null){
            caja.generar(self)
        }
    }

    method hayCaja() {
        const caja = listasGlobales.cajas().findOrElse({box => position.distance(box.position()) <= 1},{null})
        return(caja == null)
    }

    method AoS(){if(agarrando == null) self.agarrar() else self.soltar()}

    method agarrarDeIsla() {
        const ingrediente = listasGlobales.ingredientes().findOrElse({vegetal => position.distance(vegetal.position()) <= 2},{null}) 
        if(listasGlobales.ingredientes().any({ingrediente => ingrediente.position() == orientacion.sigDoble(position)})){
            agarrando = ingrediente
            game.removeVisual(ingrediente)
        }
    }
}