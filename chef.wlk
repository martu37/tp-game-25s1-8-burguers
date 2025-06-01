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
    }

    method agarrar() {
        if(!self.estaAgarrando()) { // El personaje no esta agarrando nada
            if(self.buscarObjetoCercano() != null) { // Si el personaje esta sobre un objeto hace lo siguiente
                self.agarrarObjeto(self.buscarObjetoCercano()) // Agarrar objeto
                self.eliminarVisual(self.buscarObjetoCercano()) // Eliminar imagen del objeto
            } else { // No hay objetos cercanos
                if(self.frenteACaja()) self.sacarItem() else self.agarrarDeIsla()
            }
        } else if(self.estaAgarrando()) {
            self.intentarAgregarAPlato(self.buscarObjetoCercano(), self) // El personaje esta agarrando un objeto. Intenta añadir el objeto a un plato si es que tiene
        } else {
            self.soltar()
        }
    }
    

    /*
else {// Tiene plato, entonces agrega al mismo.
            if(self.buscarObjeto() != null){ // Chequea si hay objeto cercano
                if(self.buscarObjeto().esEmplatable()) agarrando.agregarIngrediente(self.buscarObjeto()) // Si es emplatable lo agrega al plato como ingrediente
                self.eliminarVisual(self.buscarObjeto()) // Se elimina la visual del ingrediente
            } 
        }
    */
    
    method soltar() {
        if(self.frenteAIsla1() and self.cercaIsla()){
            agarrando.position(orientacion.siguiente(position)) 
            self.añadirVisual(agarrando)
            agarrando = null
        } else if(self.frenteAIsla2() and self.cercaIsla()){
            agarrando.position(orientacion.sigDoble(position)) 
            self.añadirVisual(agarrando)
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

    method AoS(){if(agarrando == null) self.agarrar() else self.soltar()}

    // Modificado el metodo de agarrarDeIsla()    
    method agarrarDeIsla() {
        if(self.buscarIngredienteEnIsla1() != null and self.cercaIsla()){
            self.agarrando(self.buscarIngredienteEnIsla2())
            self.eliminarVisual(self.buscarIngredienteEnIsla1())
        }
        else{
            if(self.buscarIngredienteEnIsla2() != null and self.cercaIsla()){
                self.agarrando(self.buscarIngredienteEnIsla2())
                self.eliminarVisual(self.buscarIngredienteEnIsla2())
            }
        }
    }

     // METODOS AUXILIARES
    // Metodo para saber si el estado de un ingrediente es Listo
    method estaListo(ingrediente) = ingrediente.estaListo() == listo
    // Agregar un ingrediente al plato que esta agarrando el personaje
    method agregarAlPlato(ingrediente, personaje) {
        personaje.agarrando().agregarIngrediente(ingrediente)
    }
    // Hacer que el personaje agarre un objeto
    method agarrarObjeto(objeto) {agarrando = objeto}
    // Saber si el personaje esta agarrando un plato
    method estaAgarrandoPlato() = !agarrando.emplatable()
    // Saber si el objeto es un ingrediente
    method esIngrediente(ingrediente) = ingrediente.esEmplatable()
    // Metodo para saber si el personaje esta agarrando algo
    method estaAgarrando() = agarrando != null
    // Metodo para eliminar la imagen de un objeto (plato o ingrediente)
    method eliminarVisual(objeto){game.removeVisual(objeto)}
    // Metodo para agregar la imagen de un objeto (plato o ingrediente)
    method añadirVisual(objeto){game.addVisual(objeto)}

    method cercaIsla() = celdasOcupadas.posiciones().any({pos => pos == orientacion.siguiente(position)})
    // Busca si tiene una isla a 1 celda de distancia de su orientacion actual
    method frenteAIsla1() = listasGlobales.islas().any({isla => isla.posicionesReales().any({pos => pos == orientacion.siguiente(position)})})
    // Busca si tiene una isla a 2 celdas de distancia de su orientacion actual
    method frenteAIsla2() = listasGlobales.islas().any({isla => isla.posicionesReales().any({pos => pos == orientacion.sigDoble(position)})}) 
    // Metodo para saber si el personaje esta parado sobre un objeto (ingrediente o plato)
    method buscarObjetoCercano() = listasGlobales.objetos().findOrElse({objeto => position.distance(objeto.position()) < 1},{null})
    // Metodo para saber si el personaje tiene enfrente una caja
    method frenteACaja() = listasGlobales.cajas().any({caja => caja.position() == orientacion.siguiente(position)}) 
    method buscarIngredienteEnIsla1() = listasGlobales.objetos().findOrElse({ingrediente => ingrediente.position() == orientacion.siguiente(position)},{null}) //Busca un ingrediente a exactamente una celda de distancia de su orientacion
    method buscarIngredienteEnIsla2() = listasGlobales.objetos().findOrElse({ingrediente => ingrediente.position() == orientacion.sigDoble(position)},{null}) //Idem a 2 celdas
    // Procedimiento de validacion para agregar un objeto a un plato
    method intentarAgregarAPlato(objeto, personaje){ 
        if(!personaje.agarrando().esEmplatable()) { // Revisa si el objeto del chef es un plato
            if(personaje.buscarObjetoCercano().esEmplatable()) {// Es plato, entonces chequea que el objeto encontrado sea un ingrediente
                if(personaje.estaListo(personaje.buscarObjetoCercano())) { // Es ingrediente, entonces chequea que este listo para servir
                    personaje.agregarAlPlato(personaje.buscarObjetoCercano()) // Añadir el ingrediente al plato
                    personaje.eliminarVisual(personaje.buscarObjetoCercano()) // Remover la imagen del ingrediente
                }
            }
        }
    }
    
}