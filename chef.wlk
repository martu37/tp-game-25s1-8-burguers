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

    method checkPosTabla(ingrediente) = listasGlobales.tablasCortar().any({tabla => tabla == ingrediente.position()})

    method cortar() {
        const ingrediente = listasGlobales.ingredientes().findOrElse({vegetal => position.distance(vegetal.position()) <= 2 and self.checkPosTabla(vegetal)},{null}) //El findOrElse en lugar de solo find se utiliza para evitar el mensaje de error cuando no encuentra algo en la terminal
        if (ingrediente != null){
            ingrediente.cortar()
        }
    }

    method agarrar() {
        const ingrediente = self.buscarIngrediente()
        if(ingrediente != null){
            agarrando = ingrediente
            game.removeVisual(ingrediente)
            return null
        } else self.sacarItem()
        if(not self.hayCaja()){
            self.agarrarDeIsla()
        }
    }
    
    method buscarIngrediente() = listasGlobales.ingredientes().findOrElse({vegetal => position.distance(vegetal.position()) < 1},{null})

    method soltar() {
        if(self.buscarIsla1() and celdasOcupadas.posiciones().any({pos => pos == orientacion.siguiente(position)})){
                    agarrando.position(orientacion.siguiente(position)) 
                    game.addVisual(agarrando)
                    agarrando = null
            } else if(self.buscarIsla2() and celdasOcupadas.posiciones().any({pos => pos == orientacion.siguiente(position)})){
                agarrando.position(orientacion.sigDoble(position)) 
                game.addVisual(agarrando)
                agarrando = null
                } else {
                        agarrando.position(position) 
                        game.addVisual(agarrando)
                        agarrando = null
                    }
    }

    method buscarIsla1() = listasGlobales.islas().any({isla => isla.posicionesReales().any({pos => pos == orientacion.siguiente(position)})})// busca si tiene una isla a 1 celda de distancia de su orientacion actual

    method buscarIsla2() = listasGlobales.islas().any({isla => isla.posicionesReales().any({pos => pos == orientacion.sigDoble(position)})}) //Idem anterior a 2 celdas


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

    method AoS(){if(agarrando == null) self.agarrar() else self.soltar()}
        
    method agarrarDeIsla() {
        var ingrediente = self.buscarIngrediente1()
        if(ingrediente != null){
            agarrando = ingrediente
            game.removeVisual(ingrediente)
        }
        else{
            ingrediente = self.buscarIngrediente2()
            if(ingrediente != null){
                agarrando = ingrediente
                game.removeVisual(ingrediente)
            }
        }
    }

    method buscarIngrediente1() = listasGlobales.ingredientes().findOrElse({ingred => ingred.position() == orientacion.siguiente(position)},{null}) //Busca un ingrediente a exactamente una celda de distancia de su orientacion
    
    method buscarIngrediente2() = listasGlobales.ingredientes().findOrElse({ingred => ingred.position() == orientacion.sigDoble(position)},{null}) //Idem a 2 celdas

    
}