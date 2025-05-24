import config.*
// Movimiento, inventario, interacciones
import wollok.game.*
import colisiones.*
import utensilios.*
import niveles.*
import ingredientes.*


object chef1 {
    var property position = game.at(1,1)
    var property orientacion = null
    var property agarrando = null 
    var property image = "chef1_base_abajo.png"

    method irA(direccion){ //Se activa al utilizar una tecla de movimiento
        const nuevaPosicion = direccion.siguiente(position) //Las direcciones estan en el archivo colisiones
        if(!celdasOcupadas.estaOcupada(nuevaPosicion) and zonaValida.dentroDelLimite(nuevaPosicion)){ //Las celdas ocupadas estan en el archivo colisiones
            position = nuevaPosicion
            
        }
        image = "chef1_base_" + direccion.orientacion() +".png"
        orientacion = direccion
    }

    method cortar() {
        const ingrediente = listasGlobales.ingredientes().findOrElse({vegetal => position.distance(vegetal.position()) <= 2},{null}) //El findOrElse en lugar de solo find se utiliza para evitar el mensaje de error cuando no encuentra algo en la terminal
        if (ingrediente != null){
            if(listasGlobales.tablasCortar().any({tabla => tabla == ingrediente.position()})){
                ingrediente.cortar()
            }
        }
    }

    method agarrar() {
        const ingrediente = listasGlobales.ingredientes().findOrElse({vegetal => position.distance(vegetal.position()) < 1},{null}) 
        if(ingrediente != null){
            agarrando = ingrediente
            game.removeVisual(ingrediente)
        } else self.sacarItem()
        
        if(not self.hayCaja()){
            self.agarrarDeIsla()
        }
    }
    
    method soltar() {
        if(listasGlobales.islas().any({isla => isla.posicionesReales().any({pos => pos == orientacion.siguiente(position)})})){
                    agarrando.position(orientacion.siguiente(position)) 
                    game.addVisual(agarrando)
                    agarrando = null
            } else if(listasGlobales.islas().any({isla => isla.posicionesReales().any({pos => pos == orientacion.sigDoble(position)})})){
                agarrando.position(orientacion.sigDoble(position)) 
                game.addVisual(agarrando)
                agarrando = null
                } else {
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
        return(caja != null)
    }

    method AoS(){
        if(agarrando == "plato") {self.AoSplato() }
            else{
                if(agarrando == null) self.agarrar() else self.soltar()
            }
        }

    method agarrarDeIsla() {
        const ingrediente = listasGlobales.ingredientes().findOrElse({ingred => position.distance(ingred.position()) <= 2},{null}) 
        if(listasGlobales.ingredientes().any({ingrediente => ingrediente.position() == orientacion.sigDoble(position) or ingrediente.position() == orientacion.siguiente(position)})){
            agarrando = ingrediente
            game.removeVisual(ingrediente)
        }
    }

    method AoSplato() {
        const ingrediente = listasGlobales.ingredientes().findOrElse({vegetal => position.distance(vegetal.position()) <= 2 and vegetal.estado() == listo},{null})
        if (ingrediente == null){
            game.addVisual(agarrando)
            agarrando == null
        }
    }

    method emplatar() {
        
    }
}