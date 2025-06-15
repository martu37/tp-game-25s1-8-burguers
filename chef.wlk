import config.*
// Movimiento, inventario, interacciones
import wollok.game.*
import colisiones.*
import utensilios.*
import niveles.*
import ingredientes.*
import sonidos.*




class Chef {
    var property position = null //posicion del chef //PARA INIT
    var orientacion = abajo // hacía donde esta mirando el chef
    var property agarrando = null // que esta agarrando el chef
    var property image = null // "chef1_base_abajo_null.png" //PARA INIT
    const property puedeCocinarse = false //auxiliar para mantener polimorfirsmo
    var property estaCortando = false // auxiliar para mantener polimorfismo
    const property estadoActual = null // auxiliar para mantener polimorfismo

    method init(pos) {
        position = pos
        game.addVisual(self)
        celdasOcupadas.ocupar(position)
    }

    method reiniciar() {
        self.agarrando(null)
        self.image("chef1_abajo_null.png")
    }

    // Metodo para cambiar la posicion del personaje
    method irA(direccion){ // Se activa, por ejemplo, al pulsar W y recibe el objeto "arriba"
        if(!celdasOcupadas.estaOcupada(direccion.siguiente(position)) and zonaValida.dentroDelLimite(direccion.siguiente(position)) and !estaCortando){  // Si la nueva celda no esta ocupada y esta dentro del rango permitido adopta la nueva posicion
            celdasOcupadas.desocupar(position)
            position = direccion.siguiente(position) // Cambia la posicion
            celdasOcupadas.ocupar(position)
        }
        //if(!estaCortando){                // Si se descomenta ya no da vueltas mientras corta
            orientacion = direccion //cambia la orientación hacía donde intento moverse, allá logrando moverse o no
            self.actualizarImagen() // actualiza la imagen
        //}
        
    }

    method actualizarImagen() // Cambia la imagen por otra con la nueva orientacion

    method checkAgarrando() { // Se usa para actualizar la imagen, devuelve el nombre del objeto que esta agarrando, en caso de que este agarrando algo.
        if(agarrando == null){
            return agarrando
        } else {
            return agarrando.nombreAgarrando()
        }
    }

    method radio(){
        if(orientacion.siguiente(position) == game.at(17,3)){
            radio.aux()
        }
    }

    method cortar() { 

        if (self.IngredienteEnTablaCorte() != null && !estaCortando && self.ingredienteCortable()) { //Revisa que este en la tabla de cortar
            estaCortando = true //indica que esta cortando algo, lo cual bloquea el movimiento
            self.IngredienteEnTablaCorte().cortar() //corta lo que encontro
            
            // Temporizador para liberar al chef después de 3 segundos
            game.schedule(2000, {estaCortando = false})
        }   
    }

    method agarrar() { 
        if(self.buscarIngrediente() != null){ //busca un ingrediente en su posición actual
            agarrando = self.buscarIngrediente() // agarra el objeto en su posición actual
            self.eliminarVisual(self.buscarIngrediente()) //elimina el visual del objeto que encontro
            self.actualizarEnManoObjeto() // envia el visual al recuadro de la esquina inferior derecha
            self.actualizarImagen() // actualiza la imagen del chef para que se vea agarrando al objeto
            return null // sale del metodo para no activar el If(not self.hayCaja()) (se usa como un break)
        } else self.sacarItem() // en caso de no tener un objeto en su misma posicion, intenta sacarlo de una caja
        if(not self.hayCaja()){                     
            self.agarrarDeIsla() // en caso de no tener una caja cerca, intenta agarrar un objeto de una isla
        }
        self.actualizarImagen() // pase lo que pase, actualiza la imagen del chef
    }

    method agarrarConPlato() {
        if(self.buscarIngrediente() != null){ //busca si tiene un ingrediente en su posicion
            if(self.buscarIngrediente().esEmplatable()){ //en caso de encontrar un ingrediente, verifica si lo puede emplatar
                agarrando.agregarIngrediente(self.buscarIngrediente()) // si es emplatable, lo guarda en el plato
                self.actualizarEnManoTexto() //actualiza el texto que indica que hay en el plato, abajo del recuadro de la esquina inferior derecha
                }
            if(self.buscarIngrediente() != null and self.buscarPlatoSarten()){ // la primera verificacion se vuelve a hacer para evitar errores, luego se busca saber si lo que encontro, en lugar de ser un ingrediente es una sarten o un plato
                agarrando.agarrarCocinado(self.buscarIngrediente(),self) //en caso de encontrar algo, intenta sacarlo de la sarten.
            }
        } else if (self.buscarIngredienteEnIsla1() != null){ //idem anterior a 1 bloque de distancia
                if(self.buscarIngredienteEnIsla1().esEmplatable()){
                    agarrando.agregarIngrediente(self.buscarIngredienteEnIsla1())
                    self.actualizarEnManoTexto()
                    }
                    if(self.buscarIngredienteEnIsla1() != null and self.buscarPlatoSartenDist1()){
                        agarrando.agarrarCocinado(self.buscarIngredienteEnIsla1(),self)
                    }
            } else if(self.buscarIngredienteEnIsla2() != null){ // idem anterior a 2 bloques de distancia
                    if(self.buscarIngredienteEnIsla2().esEmplatable()){
                        agarrando.agregarIngrediente(self.buscarIngredienteEnIsla2())
                        self.actualizarEnManoTexto()
                        }
                    if(self.buscarIngredienteEnIsla2() != null and self.buscarPlatoSartenDist2()){
                        agarrando.agarrarCocinado(self.buscarIngredienteEnIsla2(),self)
                    }
                } else{
                        self.soltar()
                    }
        self.actualizarImagen() //pase lo que pase, actualiza la imagen
    }

    method soltar() {

        if(self.buscarIsla1() and self.cercaIsla()){ //Busca una isla donde dejar un ingrediente, también verifica si esta parado frente a una isla
                if(self.buscarIngredienteEnIsla1() == null){
                        agarrando.position(orientacion.siguiente(position))
                        self.soltarAccion()
                } else if(self.buscarPlatoSartenDist1()){
                        agarrando.position(orientacion.siguiente(position)) //establece la posición de lo que esta agarrando a la misma distancia que la isla que encontro
                        self.soltarAccion()
                    }
        } else if(self.buscarIsla2() and self.cercaIsla()){ //idem anterior para una isla a 2 de distancia REAL
                if(self.buscarIngredienteEnIsla2() == null){
                        agarrando.position(orientacion.sigDoble(position)) 
                        self.soltarAccion()
                } else if(self.buscarPlatoSartenDist2()){
                        agarrando.position(orientacion.sigDoble(position)) 
                        self.soltarAccion()
                    }
        } else { //idem anterior en el lugar
                    if(self.buscarIngrediente() == null){
                        agarrando.position(position)
                        self.soltarAccion()
                    } else if(self.buscarPlatoSarten()){
                        agarrando.position(position)
                        self.soltarAccion()
                    }
        }
        self.actualizarImagen() //pase lo que pase, actualizo la imagen del chef
    }
    
    method soltarAccion() {
        self.eliminarVisual(agarrando) //elimina la visual auxiliar de abajo a la derecha
        self.borrarEnManoTexto() // elimina el texto de la visual anteriormente nombrada
        self.agregarVisual(agarrando) // agrega la visual en la nueva posición (me di cuenta que no es necesario eliminarla y volver a agregarla, ya que lo unico que estamos haciendo es cambiar su posicion)
        if(self.soltarSarten()){  //verifica si lo que estoy soltando es una sarten
            agarrando.freir() //en caso de estar soltando una sarten, intento comenzar a freir
        }
        agarrando = null //dejo de vincularme con el objeto que estaba agarrando
    }

    method sacarItem() {
        if(self.buscarCaja() != null){ //busco si tengo una caja cerca
            self.buscarCaja().generar(self) //en caso de que si, instancio un nuevo objeto
        }
    }

    method AoS(){ //AoS = agarrar o soltar
        if(!self.estaAgarrando()) { //verifico que no estoy agarrando nada
            self.agarrar() // si no estoy agarrando nada, agarro
        } else if(self.tienePlato()) { //verifico si estoy agarrando un plato o una sarten
                self.agarrarConPlato() // intento emplatar un ingrediente
            } else { 
                    self.soltar() // en caso de estar agarrando algo que no sea un plato o una sarten, suelto lo que estoy agarrando
            }
        }
        
    method agarrarDeIsla() {
        if(self.buscarIngredienteEnIsla1() != null and self.cercaIsla()){ //verifico si tengo una isla a un bloque de distancia
            agarrando = self.buscarIngredienteEnIsla1() // agarro lo que tengo a un bloque de distancia
            self.eliminarVisual(self.buscarIngredienteEnIsla1()) // elimino el visual de lo que agarre
            self.actualizarEnManoObjeto() // agrego abajo a la derecha el visual de lo que estoy agarrando
        }
        else{
            if(self.buscarIngredienteEnIsla2() != null and self.cercaIsla()){ // idem anterior a 2 bloques
                agarrando = self.buscarIngredienteEnIsla2()
                self.eliminarVisual(self.buscarIngredienteEnIsla2())
                self.actualizarEnManoObjeto()
            }
        }
        self.actualizarImagen()
    }

    //Metodos auxiliares
    method actualizarEnManoObjeto()
    method actualizarEnManoTexto()
    method borrarEnManoTexto()
    method buscarPlatoSarten() = self.buscarIngrediente().nombre() == "plato" or self.buscarIngrediente().nombre() ==  "sarten" // verifico si el objeto que busque es un plato o una sarten
    method buscarPlatoSartenDist1() = self.buscarIngredienteEnIsla1().nombre() == "plato" or self.buscarIngredienteEnIsla1().nombre() ==  "sarten" //idem anterior a 1 bloque de distancia
    method buscarPlatoSartenDist2() = self.buscarIngredienteEnIsla2().nombre() == "plato" or self.buscarIngredienteEnIsla2().nombre() ==  "sarten" //idem anterior a 2 bloques de distancia 
    method soltarSarten() = agarrando.nombre() == "sarten" and listasGlobales.hornallas().any({hornalla => hornalla == agarrando.position()}) // verifico si estoy soltando una sarten en una hornalla o no
    method IngredienteEnTablaCorte() = listasGlobales.objetos().findOrElse({vegetal => (orientacion.siguiente(position).distance(vegetal.position()) <= 1 and listasGlobales.tablasCortar().any({tabla => tabla == vegetal.position()})) and self.cercaIsla()},{null}) //verifico si tengo un objeto sobre una tabla de cortar
    method buscarCaja() = listasGlobales.cajas().findOrElse({box => position.distance(box.position()) <= 1},{null}) // busco si tengo una caja cerca
    method hayCaja() = self.buscarCaja() != null // confirmo si buscarCaja encontro una caja o no
    method agregarVisual(objeto) = game.addVisual(objeto) // agregar un visual
    method eliminarVisual(objeto) = game.removeVisual(objeto) // eliminar un visual
    method estaAgarrando() = agarrando != null // verifico si estoy agarrando algo o no
    method tienePlato() = !agarrando.esEmplatable() // verifico si tengo un plato en la mano o no
    method buscarIngrediente() = listasGlobales.objetos().findOrElse({vegetal => position == vegetal.position()},{null}) // busco si tengo un ingrediente en mi posicion actual
    method buscarIngredienteEnIsla1() = listasGlobales.objetos().findOrElse({ingred => ingred.position() == orientacion.siguiente(position)},{null}) //Busca un ingrediente a exactamente una celda de distancia de su orientacion
    method buscarIngredienteEnIsla2() = listasGlobales.objetos().findOrElse({ingred => ingred.position() == orientacion.sigDoble(position)},{null}) //Idem a 2 celdas
    method cercaIsla() = celdasOcupadas.posiciones().any({pos => pos == orientacion.siguiente(position)}) // verifico si estoy mirando una isla o no
    method buscarIsla1() = listasGlobales.islas().any({isla => isla.posicionesReales().any({pos => pos == orientacion.siguiente(position)})})// busca si tiene una isla a 1 celda de distancia de su orientacion actual
    method buscarIsla2() = listasGlobales.islas().any({isla => isla.posicionesReales().any({pos => pos == orientacion.sigDoble(position)})}) //Idem anterior a 2 celdas
    method ingredienteCortable() = self.IngredienteEnTablaCorte().puedeCortarse()
}

object chef1 inherits Chef {
    override method init(pos){
        image = "chef1_abajo_null.png"
        super(pos)
    }

    override method actualizarImagen() {image = "chef1_" + orientacion.orientacion() + "_" + self.checkAgarrando() + ".png"}

    override method actualizarEnManoObjeto(){
        enManoAuxiliar.enMano1(agarrando)
    }

    override method actualizarEnManoTexto(){
        textoEnMano1.actualizarTexto(agarrando)
    }

    override method borrarEnManoTexto(){
        textoEnMano1.text(" ")
    }
}

object chef2 inherits Chef {
    override method init(pos){
        image = "chef2_abajo_null.png"
        super(pos)
    }

    override method actualizarImagen() {image = "chef2_" + orientacion.orientacion() + "_" + self.checkAgarrando() + ".png"}

    override method actualizarEnManoObjeto(){
        enManoAuxiliar.enMano2(agarrando)
    }

    override method actualizarEnManoTexto(){
        textoEnMano2.actualizarTexto(agarrando)
    }

    override method borrarEnManoTexto(){
        textoEnMano2.text(" ")
    }
}