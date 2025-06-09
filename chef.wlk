import config.*
// Movimiento, inventario, interacciones
import wollok.game.*
import colisiones.*
import utensilios.*
import niveles.*
import ingredientes.*
import sonidos.*


object chef1 {
    var property position = game.at(2,4)
    var property orientacion = null
    var property agarrando = null 
    var property image = "chef1_abajo_null.png" // "chef1_base_abajo_null.png"
    const property puedeCocinarse = false 
    var property estaCortando = false
    const property estadoActual = null

    // Metodo para cambiar la posicion del personaje
    method irA(direccion){ // Se activa al pulsar W y recibe el objeto "arriba"
        if(!celdasOcupadas.estaOcupada(direccion.siguiente(position)) and zonaValida.dentroDelLimite(direccion.siguiente(position)) and !estaCortando){  // Si la nueva celda no esta ocupada y esta dentro del rango permitido adopta la nueva posicion
            position = direccion.siguiente(position) // Cambia la posicion
        }
        //if(!estaCortando){                // Si se descomenta ya no da vueltas mientras corta
            orientacion = direccion
            self.actImagen()
        //}
        
    }

    method actImagen() {image = "chef1_" + orientacion.orientacion() + "_" + self.checkAgarrando() + ".png"}// Cambia la imagen por otra con la nueva orientacion

    method checkAgarrando() { 
        if(agarrando == null){
            return agarrando
        } else if(agarrando.nombre() != "sarten") {
                return agarrando.nombreAgarrando()
            } else{
                return agarrando.nombreAgarrando()
            }
    }

    method cortar() {
        if (self.IngredienteEnTablaCorte() != null && !estaCortando) {
            estaCortando = true
            self.IngredienteEnTablaCorte().cortar()
            
            // Temporizador para liberar al chef después de 3 segundos
            game.onTick(3000, "liberarChef", {
                estaCortando = false
                game.removeTickEvent("liberarChef")
            })
        }
    }

    method agarrar() {
        if(self.buscarIngrediente() != null){
            agarrando = self.buscarIngrediente()
            self.eliminarVisual(self.buscarIngrediente())
            enManoAuxiliar.enMano(agarrando)
            self.actImagen()
            return null
        } else self.sacarItem()
        if(not self.hayCaja()){
            self.agarrarDeIsla()
        }
        self.actImagen()
    }

    method agarrarConPlato() {
        if(self.buscarIngrediente() != null){
            if(self.buscarIngrediente().esEmplatable()){
                agarrando.agregarIngrediente(self.buscarIngrediente())
                textoEnMano.actualizarTexto(agarrando)
                }
            if(self.buscarIngrediente().nombre() == "plato" or self.buscarIngrediente().nombre() ==  "sarten"){
                agarrando.agarrarCocinado(self.buscarIngrediente())
            }
        } else if (self.buscarIngredienteEnIsla1() != null){
                if(self.buscarIngredienteEnIsla1().esEmplatable()){
                    agarrando.agregarIngrediente(self.buscarIngredienteEnIsla1())
                    textoEnMano.actualizarTexto(agarrando)
                    }
                    if(self.buscarIngredienteEnIsla1().nombre() == "plato" or self.buscarIngredienteEnIsla1().nombre() ==  "sarten"){
                        agarrando.agarrarCocinado(self.buscarIngredienteEnIsla1())
                    }
            } else if(self.buscarIngredienteEnIsla2() != null){
                    if(self.buscarIngredienteEnIsla2().esEmplatable()){
                        agarrando.agregarIngrediente(self.buscarIngredienteEnIsla2())
                        textoEnMano.actualizarTexto(agarrando)
                        }
                    if(self.buscarIngredienteEnIsla2().nombre() == "plato" or self.buscarIngredienteEnIsla2().nombre() ==  "sarten"){
                        agarrando.agarrarCocinado(self.buscarIngredienteEnIsla2())
                    }
                } else{
                        self.soltar()
                    }
        self.actImagen()
    }

    method soltar() {

        if(self.buscarIsla1() and self.cercaIsla() /*and self.buscarIngredienteEnIsla1() == null*/){
                    agarrando.position(orientacion.siguiente(position))
                    self.eliminarVisual(agarrando) 
                    textoEnMano.text(" ")
                    self.agregarVisual(agarrando)
                    if(self.soltarSarten()){
                        agarrando.freir()
                    }
                    agarrando = null
        } else if(self.buscarIsla2() and self.cercaIsla() /*and self.buscarIngredienteEnIsla2() == null*/){
                    agarrando.position(orientacion.sigDoble(position)) 
                    self.eliminarVisual(agarrando) 
                    textoEnMano.text(" ")
                    self.agregarVisual(agarrando)
                    if(self.soltarSarten()){
                        agarrando.freir()
                    }
                    agarrando = null
        } else /*if(self.buscarIngrediente()==null)*/{
                    agarrando.position(position)
                    self.eliminarVisual(agarrando)
                    textoEnMano.text(" ")  
                    self.agregarVisual(agarrando)
                    if(self.soltarSarten()){
                        agarrando.freir()
                    }
                    agarrando = null //Ver si se pueden combinar todos los agarrando == null al final del metodo
        }
        self.actImagen()
    } 

    method sacarItem() {
        if(self.buscarCaja() != null){
            self.buscarCaja().generar(self)
        }
    }

    method AoS(){
        if(!self.estaAgarrando()) {
            self.agarrar()
        } else if(self.tienePlato()) {
                self.agarrarConPlato()
            } else {
                    self.soltar()
            }
        }
        
    method agarrarDeIsla() {
        if(self.buscarIngredienteEnIsla1() != null and self.cercaIsla()){
            agarrando = self.buscarIngredienteEnIsla1()
            self.eliminarVisual(self.buscarIngredienteEnIsla1())
            enManoAuxiliar.enMano(agarrando)
        }
        else{
            if(self.buscarIngredienteEnIsla2() != null and self.cercaIsla()){
                agarrando = self.buscarIngredienteEnIsla2()
                self.eliminarVisual(self.buscarIngredienteEnIsla2())
                enManoAuxiliar.enMano(agarrando)
            }
        }
        self.actImagen()
    }

    //Metodos auxiliares
    method soltarSarten() = agarrando.nombre() == "sarten" and listasGlobales.hornallas().any({hornalla => hornalla == agarrando.position()})
    method IngredienteEnTablaCorte() = listasGlobales.objetos().findOrElse({vegetal => (orientacion.siguiente(position).distance(vegetal.position()) <= 1 and listasGlobales.tablasCortar().any({tabla => tabla == vegetal.position()})) and self.cercaIsla()},{null})
    method buscarCaja() = listasGlobales.cajas().findOrElse({box => position.distance(box.position()) <= 1},{null}) 
    method hayCaja() = self.buscarCaja() != null
    method agregarVisual(objeto) = game.addVisual(objeto)
    method eliminarVisual(objeto) = game.removeVisual(objeto)
    method estaAgarrando() = agarrando != null 
    method tienePlato() = !agarrando.esEmplatable()
    method buscarIngrediente() = listasGlobales.objetos().findOrElse({vegetal => position == vegetal.position()},{null})
    method buscarIngredienteEnIsla1() = listasGlobales.objetos().findOrElse({ingred => ingred.position() == orientacion.siguiente(position)},{null}) //Busca un ingrediente a exactamente una celda de distancia de su orientacion
    method buscarIngredienteEnIsla2() = listasGlobales.objetos().findOrElse({ingred => ingred.position() == orientacion.sigDoble(position)},{null}) //Idem a 2 celdas
    method cercaIsla() = celdasOcupadas.posiciones().any({pos => pos == orientacion.siguiente(position)})
    method buscarIsla1() = listasGlobales.islas().any({isla => isla.posicionesReales().any({pos => pos == orientacion.siguiente(position)})})// busca si tiene una isla a 1 celda de distancia de su orientacion actual
    method buscarIsla2() = listasGlobales.islas().any({isla => isla.posicionesReales().any({pos => pos == orientacion.sigDoble(position)})}) //Idem anterior a 2 celdas
}