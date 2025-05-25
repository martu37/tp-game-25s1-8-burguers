import config.*
// Movimiento, inventario, interacciones
import wollok.game.*
import colisiones.*
import utensilios.*
import niveles.*
<<<<<<< HEAD
import ingredientes.*

=======
>>>>>>> rama-bruno

object chef1 {
    var property position = game.at(1,1)
    var property orientacion = null
    var property agarrando = null 
<<<<<<< HEAD
    var property image = "chef1_base_abajo.png"

    method irA(direccion){ //Se activa al utilizar una tecla de movimiento
        const nuevaPosicion = direccion.siguiente(position) //Las direcciones estan en el archivo colisiones
        if(!celdasOcupadas.estaOcupada(nuevaPosicion) and zonaValida.dentroDelLimite(nuevaPosicion)){ //Las celdas ocupadas estan en el archivo colisiones
            position = nuevaPosicion
            
        }
        image = "chef1_base_" + direccion.orientacion() +".png"
        orientacion = direccion
    }

    method IngredienteEnTablaCorte() = listasGlobales.ingredientes().findOrElse({vegetal => orientacion.siguiente(position).distance(vegetal.position()) <= 1 and listasGlobales.tablasCortar().any({tabla => tabla == vegetal.position()})},{null})

    method cortar() {
        const ingrediente = self.IngredienteEnTablaCorte() 
=======
    var property image = "character_1.png"

    method irA(direccion){ // Se activa al pulsar W y recibe el objeto "arriba"
        const nuevaPosicion = direccion.siguiente(position) // direccion.siguiente(position.up(1)) devuelve la misma posicion un lugar mas arriba
        if(!celdasOcupadas.estaOcupada(nuevaPosicion) and zonaValida.dentroDelLimite(nuevaPosicion)){  // Si la nueva celda no esta ocupada y esta dentro del rango permitido adopta la nueva posicion
            position = nuevaPosicion // Cambia la posicion
            
        }
        image = "chef1_base_" + direccion.orientacion() +".png" // Cambia la imagen por otra con la nueva orientacion
        orientacion = direccion
    }

    /*
    method cortar() {
        const ingrediente = listasGlobales.ingredientes().findOrElse({vegetal => position.distance(vegetal.position()) <= 1},{null}) //El findOrElse en lugar de solo find se utiliza para evitar el mensaje de error cuando no encuentra algo en la terminal
>>>>>>> rama-bruno
        if (ingrediente != null){
            ingrediente.cortar()
        }
    }
    */

<<<<<<< HEAD
    method agarrar() {
        const ingrediente = self.buscarIngrediente()
        if(ingrediente != null){
=======
    method agarrar() {    
        if(agarrando == null){ // No esta agarrando objeto
            if(self.buscarObjeto() != null){ // Saber si hay objeto cercano para agarrar
                self.agarrando(self.buscarObjeto()) // Agarra objeto, plato o ingrediente
                self.eliminarVisual(agarrando) // Elimina la imagen para que el objeto desaparezca visualmente
            }
        } else if(!agarrando.esEmplatable()){ // Chequea que no sea emplatable (si no lo es, es un plato)
            if(self.buscarObjeto() != null){
                if(self.buscarObjeto().esEmplatable()) agarrando.agregarIngrediente(self.buscarObjeto())
                self.eliminarVisual(self.buscarObjeto())
            }
        }
    }

    /*
else {// Tiene plato, entonces agrega al mismo
            if(self.buscarObjeto() != null){ // Chequea si hay objeto cercano
                if(self.buscarObjeto().esEmplatable()) agarrando.agregarIngrediente(self.buscarObjeto()) // Si es emplatable lo agrega al plato como ingrediente
                self.eliminarVisual(self.buscarObjeto()) // Se elimina la visual del ingrediente
            } 
        }
    */

    // Metodo que devuelve un plato o ingrediente en la misma posicion que el personaje
    method buscarObjeto() = listasGlobales.objetos().findOrElse({objeto => position.distance(objeto.position()) < 1}, {null})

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
        if(self.buscarCaja() != null){
            self.buscarCaja().generar(self)
        }
    }

    method buscarCaja() {
        return listasGlobales.cajas().findOrElse({box => position.distance(box.position()) <= 1},{null}) // Metodo que devuelve caja 
    }

    method hayCaja() {
        const caja = listasGlobales.cajas().findOrElse({box => position.distance(box.position()) <= 1},{null})
        return(caja == null)
    }

    method AoS(){if(agarrando == null or !agarrando.esEmplatable()) self.agarrar() else self.soltar()}

    /*
    method agarrarDeIsla() {
        const ingrediente = listasGlobales.ingredientes().findOrElse({vegetal => position.distance(vegetal.position()) <= 2},{null}) 
        if(listasGlobales.ingredientes().any({ingrediente => ingrediente.position() == orientacion.sigDoble(position)})){
>>>>>>> rama-bruno
            agarrando = ingrediente
            game.removeVisual(ingrediente)
            return null
        } else self.sacarItem()
        if(not self.hayCaja()){
            self.agarrarDeIsla()
        }
    }
<<<<<<< HEAD
    
    method buscarIngrediente() = listasGlobales.ingredientes().findOrElse({vegetal => position.distance(vegetal.position()) < 1},{null})

    method soltar() {
        if(self.buscarIsla1() and self.cercaIsla()){
                    agarrando.position(orientacion.siguiente(position)) 
                    game.addVisual(agarrando)
                    agarrando = null
            } else if(self.buscarIsla2() and self.cercaIsla()){
                agarrando.position(orientacion.sigDoble(position)) 
                game.addVisual(agarrando)
                agarrando = null
                } else {
                        agarrando.position(position) 
                        game.addVisual(agarrando)
                        agarrando = null
                    }
    }

    method cercaIsla() = celdasOcupadas.posiciones().any({pos => pos == orientacion.siguiente(position)})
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
        if(ingrediente != null and self.cercaIsla()){
            agarrando = ingrediente
            game.removeVisual(ingrediente)
        }
        else{
            ingrediente = self.buscarIngrediente2()
            if(ingrediente != null and self.cercaIsla()){
                agarrando = ingrediente
                game.removeVisual(ingrediente)
            }
        }
    }

    method buscarIngrediente1() = listasGlobales.ingredientes().findOrElse({ingred => ingred.position() == orientacion.siguiente(position)},{null}) //Busca un ingrediente a exactamente una celda de distancia de su orientacion
    
    method buscarIngrediente2() = listasGlobales.ingredientes().findOrElse({ingred => ingred.position() == orientacion.sigDoble(position)},{null}) //Idem a 2 celdas

    
=======
    */

    method eliminarVisual(objeto){game.removeVisual(objeto)}
>>>>>>> rama-bruno
}