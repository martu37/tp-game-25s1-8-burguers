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

    method agarrar(){
        if(!self.estaAgarrando()){ // El chef no esta agarrando nada
            if(self.buscarObjetoCercano() != null){ // Si el chef esta sobre un objeto hace lo siguiente
                self.agarrando(self.buscarObjetoCercano()) // Agarra el objeto
                self.eliminarVisual(agarrando) // Se elimina la imagen del objeto
            } else { // No esta sobre un objeto
                if(self.frenteACaja()) { // Saber si esta frente a una caja
                    self.sacarItem() // Instanciar la clase de la caja
                } else {
                    self.agarrarDeIsla()
                }
            }
        } else { // Ya esta agarrando un objeto
            if(!agarrando.esEmplatable()) { // Revisa si el objeto que esta agarrando es un plato o no
                if(self.buscarObjetoCercano().esEmplatable()) { // Es un plato, ahora revisa si el objeto encontrado es un plato o un ingrediente
                    if(self.estaListo(self.buscarObjetoCercano())){ // Es un ingrediente, entonces revisa si ya se encuentra listo
                        agarrando.agregarIngrediente(self.buscarObjetoCercano()) // Esta listo, entonces lo agrega al plato
                        self.eliminarVisual(self.buscarObjetoCercano()) // Se elimina la imagen del objeto
                    }
                }
            }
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
    // Metodo para saber si el personaje esta agarrando algo
    method estaAgarrando() = agarrando != null
    // Metodo para eliminar la imagen de un objeto (plato o ingrediente)
    method eliminarVisual(objeto){game.removeVisual(objeto)}
    method cercaIsla() = celdasOcupadas.posiciones().any({pos => pos == orientacion.siguiente(position)})
    // Busca si tiene una isla a 1 celda de distancia de su orientacion actual
    method buscarIsla1() = listasGlobales.islas().any({isla => isla.posicionesReales().any({pos => pos == orientacion.siguiente(position)})})
    // Busca si tiene una isla a 2 celdas de distancia de su orientacion actual
    method buscarIsla2() = listasGlobales.islas().any({isla => isla.posicionesReales().any({pos => pos == orientacion.sigDoble(position)})}) 
    // Metodo para saber si el personaje esta parado sobre un objeto (ingrediente o plato)
    method buscarObjetoCercano() = listasGlobales.objetos().findOrElse({objeto => position.distance(objeto.position()) < 1},{null})
    // Metodo para saber si el personaje tiene enfrente una caja
    method frenteACaja() = listasGlobales.cajas().any({caja => caja.position() == orientacion.siguiente(position)}) 
    method buscarIngredienteEnIsla1() = listasGlobales.objetos().findOrElse({ingrediente => ingrediente.position() == orientacion.siguiente(position)},{null}) //Busca un ingrediente a exactamente una celda de distancia de su orientacion
    method buscarIngredienteEnIsla2() = listasGlobales.objetos().findOrElse({ingrediente => ingrediente.position() == orientacion.sigDoble(position)},{null}) //Idem a 2 celdas

    
}