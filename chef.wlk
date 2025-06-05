import config.*
// Movimiento, inventario, interacciones
import wollok.game.*
import colisiones.*
import utensilios.*
import niveles.*
import ingredientes.*


object chef1 {
    var property position = game.at(2,4)
    var property orientacion = null
    var property agarrando = null 
    var property image = "chef1_base_abajo.png"

    method irA(direccion){ // Se activa al pulsar W y recibe el objeto "arriba"
        const nuevaPosicion = direccion.siguiente(position) // direccion.siguiente(position.up(1)) devuelve la misma posicion un lugar mas arriba
        if(!celdasOcupadas.estaOcupada(nuevaPosicion) and zonaValida.dentroDelLimite(nuevaPosicion)){  // Si la nueva celda no esta ocupada y esta dentro del rango permitido adopta la nueva posicion
            position = nuevaPosicion // Cambia la posicion
            
        }
        image = "chef1_base_" + direccion.orientacion() +".png" // Cambia la imagen por otra con la nueva orientacion
        orientacion = direccion
    }

    method IngredienteEnTablaCorte() = listasGlobales.objetos().findOrElse({vegetal => orientacion.siguiente(position).distance(vegetal.position()) <= 1 and listasGlobales.tablasCortar().any({tabla => tabla == vegetal.position()})},{null})

    method cortar() {
        const ingrediente = self.IngredienteEnTablaCorte() 
        if (ingrediente != null){
            ingrediente.cortar()
        }
        console.println("estoy cortando")
        // por ahora pongo la acción fuera de null para prueba
        game.sound("corta.mp3").play()
        //observaciones: chef no deberia poder moverse mientras realiza esta acción (martu)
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
    /* Fusionar este codigo con el de arriba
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
    
    method buscarIngrediente() = listasGlobales.objetos().findOrElse({vegetal => position.distance(vegetal.position()) < 1},{null})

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
        var ingrediente = self.buscarIngredienteEnIsla1()
        if(ingrediente != null and self.cercaIsla()){
            agarrando = ingrediente
            game.removeVisual(ingrediente)
        }
        else{
            ingrediente = self.buscarIngredienteEnIsla2()
            if(ingrediente != null and self.cercaIsla()){
                agarrando = ingrediente
                game.removeVisual(ingrediente)
            }
        }
    }

    method buscarIngredienteEnIsla1() = listasGlobales.objetos().findOrElse({ingred => ingred.position() == orientacion.siguiente(position)},{null}) //Busca un ingrediente a exactamente una celda de distancia de su orientacion
    
    method buscarIngredienteEnIsla2() = listasGlobales.objetos().findOrElse({ingred => ingred.position() == orientacion.sigDoble(position)},{null}) //Idem a 2 celdas

    
}