import chef.*
import config.*
// Sartén, islas, cajas, tabla, plato, mostrador
import wollok.game.*
import colisiones.*
import ingredientes.*

//Clases caja para instanciar ingredientes
class Cajas {
    const property position
    var property ingrediente = null
    
    method image() 

    method agregarse() {
        celdasOcupadas.ocupar(position)
        listasGlobales.cajas().add(self)
    }

    //Este método genera el ingrediente en la posición del chef cuando lo saca de la caja
    method generar(personaje) {
        game.addVisual(ingrediente)
        ingrediente.init()
        ingrediente.agregarse()
    }
}

class CajaPlato inherits Cajas {
    override method image() = null

    override method generar(personaje) {
        const plato = new Plato(position = personaje.position())
        game.addVisual(plato)
        plato.agregarse()
        game.onCollideDo(plato, {ing => plato.agregarIngrediente(ing)})
    }
}

class CajaPan inherits Cajas {
    override method image() = "caja-pan.jpg"

    override method generar(personaje){
        ingrediente = new Pan(position = personaje.position())
        super(personaje)
    }
   
}

class CajaQueso inherits Cajas {
   override method image() = "caja-queso.jpg"

    override method generar(personaje){
        ingrediente = new Queso(position = personaje.position())
        super(personaje)
    }
}

class CajaPaty inherits Cajas {
    override method image() = "caja-paty.jpg"

    override method generar(personaje){
        ingrediente = new Paty(position = personaje.position())
        super(personaje)
    }
}

<<<<<<< HEAD

=======
>>>>>>> a2c83f7a194866c1ba5723e9e3948db915d28fcc
class CajaTomate inherits Cajas {
    override method image() = "caja-tomate.jpg"
    
    override method generar(personaje){
        ingrediente = new Tomate(position = personaje.position())
        super(personaje)
    }
}

class CajaLechuga inherits Cajas {
    override method image() = "caja-lechuga.jpg"

    override method generar(personaje){
        ingrediente = new Lechuga(position = personaje.position())
        super(personaje)
    }
}

class CajaCebolla inherits Cajas {
    override method image() = "caja-cebolla.jpg"

    override method generar(personaje){
        ingrediente = new Cebolla(position = personaje.position())
        super(personaje)
    }
}
//Clases Islas con diferentes utensilios
class Islas {
    var property position
    var property posicionesReales = []
    const property estadoActual = null 
    
    method image() = "prueba-isla-7.png"

    method inicializar() {
        celdasOcupadas.ocupar(position)
        celdasOcupadas.ocupar(position.up(1))
        celdasOcupadas.ocupar(position.up(1).right(1))
        celdasOcupadas.ocupar(position.right(1))
        celdasOcupadas.ocupar(position.up(1).right(2))
        celdasOcupadas.ocupar(position.right(2))
        posicionesReales = [position.up(1),position.up(1).right(1),position.up(1).right(2)]
        listasGlobales.islas().add(self)
    }
}

class IslasFondo inherits Islas {
    override method image() = null
    //position = game.at(1, 3)
    const posicionesY = [1,2,3,4,5,6,7,8,9,10,11,12,13,14,15] //Posicione en Y (-1) donde voy a tener la mesa incrustada en el fondo
    const posicionesX = [1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16] //Posicione en X (-2) donde voy a tener la mesa incrustada en el fondo
    override method inicializar(){
        celdasOcupadas.ocupar(position) //ocupo donde nace, siempre debe ser (1,3)
        self.ocuparColumna() // ocupo la columna izquierda de mesadas
        self.ocuparFila() // Ocupo la fila de abajo de mesadas
        position = game.at(18,3) //Me muevo abajo a la derecha
        celdasOcupadas.ocupar(position) // ocupo esa posicion
        self.ocuparColumna() // Ocupo la columna derecha de islas
        position = game.at(1,18) // me muevo arriba a la izquierda
        self.ocuparFila() // ocupo la fila de arriba de mesadas
        listasGlobales.islas().add(self) // paso la isla del fondo a la lista donde se encuentran todas las islas del juego
    }

    method ocuparFila() {
        posicionesX.forEach({pos => 
        celdasOcupadas.ocupar(position.right(pos))
        posicionesReales.add(position.right(pos))
        }) // Recorro toda la lista de posiciones en X, ocupando las celdas, y agregandolas a las posicionesReales de islas
    }

    method ocuparColumna() {
        posicionesY.forEach({pos =>
        celdasOcupadas.ocupar(position.up(pos))
        posicionesReales.add(position.up(pos))
        }) // Recorro toda la lista de posiciones en Y, ocupando las celdas, y agregandolas a las posicionesReales de islas
    }
}

class IslasConTabla inherits Islas{
    const property posicionTabla = position.up(1).right(1)

    override method image() = "prueba-isla-tabla-3.png"

    override method inicializar() {
        super()
        listasGlobales.tablasCortar().add(posicionTabla)
    }
}

class IslasConHornalla inherits Islas {
    const property posicionHornallas = [position.up(1),position.up(1).right(2)] 

    override method image() = "prueba-isla-hornalla-1.png"

    override method inicializar() {
        super()
        posicionHornallas.forEach({hornalla => listasGlobales.hornallas().add(hornalla)})
        const sarten1 = new Sartenes(position = posicionHornallas.get(0))
        const sarten2 = new Sartenes(position = posicionHornallas.get(1))
        sarten1.inicializar()
        sarten2.inicializar()
        game.whenCollideDo(sarten1, {ingr => 
            sarten1.agregarIngrediente(ingr)
        })
        game.whenCollideDo(sarten2, {ingr => 
            sarten2.agregarIngrediente(ingr)
        })
    }
}

class IslaCostado inherits Islas { //otra forma de crear una isla, en esta ocación son 4 celdas de largo, donde 3 son "reales" y 1 "relieve"
    override method image() = "prueba-isla-izquierda-4.png"

    override method inicializar() {
        celdasOcupadas.ocupar(position)
        celdasOcupadas.ocupar(position.up(1))
        celdasOcupadas.ocupar(position.up(2))
        celdasOcupadas.ocupar(position.up(3))
        posicionesReales = [position.up(1),position.up(2),position.up(3),position.up(4)]
        listasGlobales.islas().add(self)
    }
}

class IslaCostadoTabla inherits IslaCostado { // fundiona igual que una isla de costado, solo que con una tabla en el medio
    const property posicionTabla = position.up(2)

    override method image() = "prueba-isla-costado-tabla-1.png"
    
    override method inicializar(){
        super()
        listasGlobales.tablasCortar().add(posicionTabla)
    }
}

class IslaCostadoHornalla inherits IslaCostado {
    const property posicionHornallas = [position.up(2)] 

    override method image() = "prueba-isla-costado-hornalla-1.png"

    override method inicializar() {
        super()
        posicionHornallas.forEach({hornalla => listasGlobales.hornallas().add(hornalla)})
        const sarten1 = new Sartenes(position = posicionHornallas.get(0))
        sarten1.inicializar()
        game.whenCollideDo(sarten1, {ingr => 
            sarten1.agregarIngrediente(ingr)
        })
    }
}

class IslaAbajo inherits Islas {
    override method image() = "prueba-isla-abajo-1.png"

    override method inicializar() {
        celdasOcupadas.ocupar(position)
        celdasOcupadas.ocupar(position.right(1))
        celdasOcupadas.ocupar(position.right(2))
        posicionesReales = [position,position.right(1),position.right(2)]
        listasGlobales.islas().add(self)
    }
}

class IslaAbajoTabla inherits IslaAbajo {
    const property posicionTabla = position.right(1)

    override method image() = "prueba-isla-abajo-tabla-1.png"

    override method inicializar(){
        super()
        listasGlobales.tablasCortar().add(posicionTabla)
    }
}

class IslaAbajoHornalla inherits IslaAbajo {
    const property posicionHornallas = [position,position.right(2)]

    method puedeCocinarse() = false

    override method image() = "prueba-isla-abajo-hornalla-1.png"

    override method inicializar(){
        super()
        posicionHornallas.forEach({hornalla => listasGlobales.hornallas().add(hornalla)})
        const sarten1 = new Sartenes(position = posicionHornallas.get(0))
        const sarten2 = new Sartenes(position = posicionHornallas.get(1))
        sarten1.inicializar()
        sarten2.inicializar()
        game.whenCollideDo(sarten1, {ingr => 
            sarten1.agregarIngrediente(ingr)
        })
        game.whenCollideDo(sarten2, {ingr => 
            sarten2.agregarIngrediente(ingr)
        })
    }
}

class CodoArribaDerecha inherits Islas {
    override method image() = "prueba-codo-arriba-derecha-1.png"
    override method inicializar() {
        celdasOcupadas.ocupar(position)
        celdasOcupadas.ocupar(position.up(1))
        celdasOcupadas.ocupar(position.right(1))
        posicionesReales = [position, position.up(1), position.right(1)]
        listasGlobales.islas().add(self)
    }
}

class CodoArribaIzquierda inherits Islas {
    override method image() = "prueba-codo-arriba-izquierda-1.png"
    override method inicializar() {
        celdasOcupadas.ocupar(position)
        celdasOcupadas.ocupar(position.right(1).up(1))
        celdasOcupadas.ocupar(position.right(1))
        posicionesReales = [position, position.right(1).up(1), position.right(1)]
        listasGlobales.islas().add(self)
    }
}

class CodoAbajoDerecha inherits Islas {
    override method image() = "prueba-codo-abajo-derecha-1.png"
    override method inicializar() {
        celdasOcupadas.ocupar(position)
        celdasOcupadas.ocupar(position.up(1))
        celdasOcupadas.ocupar(position.up(1).right(1))
        posicionesReales = [position, position.up(1), position.up(1).right(1)]
        listasGlobales.islas().add(self)
    }
}

class CodoAbajoIzquierda inherits Islas {
    override method image() = "prueba-codo-abajo-izquierda-3.png"
    override method inicializar() {
        celdasOcupadas.ocupar(position.up(1))
        celdasOcupadas.ocupar(position.right(1))
        celdasOcupadas.ocupar(position.up(1).right(1))
        posicionesReales = [position.right(1), position.up(1), position.up(1).right(1)]
        listasGlobales.islas().add(self)
    }
}

//Fin clases islas

//objetos de cocina
class Plato {
    var property image = "plato4.png"
    var property position
    const property ingredientes = #{}
    const property nombre = "plato"
    const property ordenIngredientes = ["pan", "paty", "queso", "lechuga", "tomate", "cebolla"]

    const property nombreAgarrando = "plato" //se usa para las actualizaciones de imagen del chef 

    method ingredientesNombres() = ingredientes.map({ing => ing.nombre()}) 

    method nombresEnPlato() = ordenIngredientes.filter({i => self.ingredientesNombres().contains(i)})

    method esEmplatable() = false
    method agregarIngrediente(ingrediente){
        if(ingrediente.estadoActual() == listo and self.checkRepetido(ingrediente)){
            listasGlobales.objetos().remove(ingrediente)
            ingredientes.add(ingrediente) 
            self.removerVisual(ingrediente)
            self.actualizarImagen()
        }
    } //Ver que hacer en el caso de que quieran ingresar dos veces el mismo ingrediente al plato
    method agregarse(){listasGlobales.objetos().add(self)}
    method removerVisual(ingrediente) {game.removeVisual(ingrediente)}
    method cortar() {}

    method checkRepetido(ingrediente) = !ingredientes.any({ing => ingrediente.nombre() == ing.nombre()})

    method actualizarImagen() {
        const presentes = ordenIngredientes.filter({i => self.ingredientesNombres().contains(i)})
        if (presentes.isEmpty()) {
            image = "plato4.png"
        } else {
            image = "plato_" + presentes.join("_") + ".png"
        }
    }

    method agarrarCocinado(sarten) {
        if(sarten.nombre() == "sarten"){
            if(sarten.enSarten() != null){
                if(self.checkRepetido(sarten.enSarten())){
                    self.agregarIngrediente(sarten.enSarten())
                    sarten.enSarten(null)
                    sarten.actualizarImagen()
                    textoEnMano.actualizarTexto(self)
                }
            }
        }
    }
}

class Sartenes {
    var property image = "sarten_null.png"
    var property position
    var property enSarten = null
    const property nombre = "sarten"
    
    method nombreAgarrando() = "sarten_" + self.checkEnSarten()

    method checkEnSarten() = if(enSarten == null){enSarten} else {enSarten.nombreAgarrando()} 

    method esEmplatable() = false

    method agregarIngrediente(ingrediente) {
        if(ingrediente.puedeCocinarse() and enSarten == null){ // verifica que el ingrediente se pueda cocinar y que este en la sarten
            enSarten = ingrediente
            ingrediente.dentroDe(self)
            game.removeVisual(ingrediente)
            listasGlobales.objetos().remove(ingrediente)
            self.actualizarImagen()
            chef1.actualizarImagen()
            self.enHornalla()    
        }
    }

    method actualizarImagen()  {image = "sarten_" + self.checkEnSarten() + ".png"}
    
    method agarrarCocinado(plato) { //en este caso sería dejar cocinado pero para aplicar polimorfismo tiene el nombre agarrarCocinando()
        if(plato.nombre() == "plato"){
            if(enSarten != null){
                if(plato.checkRepetido(enSarten)){
                    plato.agregarIngrediente(enSarten)
                    plato.actualizarImagen()
                    enSarten = null
                    self.actualizarImagen()
                }
            }
        }
    }

    method freir() {
        if(enSarten != null){
            if(enSarten.puedeCocinarse()){
                enSarten.freir()
            }
        }
    } 

    method cortar(){}

    method inicializar() {
        listasGlobales.objetos().add(self)
        game.addVisual(self)
    }
    //funcion aux
    method enHornalla() = if(listasGlobales.hornallas().any({hornalla => hornalla == position})) {self.freir()}
}

class CestoBasura {
    const property image = "basurero.png" // Falta imagen
    const property position // Despues se puede cambiar a Var
    const property posicionesReales = #{position}

    method inicializar() {
        celdasOcupadas.ocupar(position)
        listasGlobales.islas().add(self)
        game.onCollideDo(self, {aux => self.tirarBasura(aux)})
    }
    

    method tirarBasura(objeto) { 
        if(self.esPlato(objeto)) {
        objeto.ingredientes().clear()
        objeto.actualizarImagen()
    } else if (objeto.nombre() == "sarten") {
        // Si es una sartén, limpia su contenido
        objeto.enSarten(null)
        objeto.actualizarImagen()
    } else {
        // Para otros objetos, los elimina completamente
        game.removeVisual(objeto)
        listasGlobales.objetos().remove(objeto)
    }
    }
    
<<<<<<< HEAD
    method esPlato(objeto) = !objeto.esEmplatable()
}

object contadorPedidos {
    var property contador = 0
    method aumentarContador() {
        contador += 1
        self.actualizar_digitos()
    }
    method calcularUnidades() = contador%10
    method calcularDecenas() = self.dividir_y_truncar(contador, 10) 
    method dividir_y_truncar(dividendo, divisor) = (dividendo/divisor).truncate(0)
    method actualizar_digitos() {
        cont_dig_2.cambiarImagen(self.calcularUnidades())
        cont_dig_1.cambiarImagen(self.calcularDecenas())
    }
}

object cont_dig_1 {
    var property image = "cero_1.png"
    var property position =  game.at(6,1)
    const property imagenes = ["cero", "uno", "dos", "tres", "cuatro", "cinco", "seis", "siete", "ocho", "nueve"] 
    method cambiarImagen(pos) {image = self.imagenes().get(pos) + "_1.png"}
}

object cont_dig_2 {
    var property image = "cero_1.png"
    var property position = game.at(7,1)
    const property imagenes = ["cero", "uno", "dos", "tres", "cuatro", "cinco", "seis", "siete", "ocho", "nueve"] 
    method cambiarImagen(pos) {image = self.imagenes().get(pos) + "_1.png"}
}

object listaPedidos {
    const property cooldown = 10
    const property pedidos = []
    const posiciones = [game.at(3,10), game.at(2, 10), game.at(1, 10)]
    method agregarPedido(pedido) {pedidos.add(pedido)}
    method eliminarPedidoCompletado(plato) {
        pedidos.forEach({pedido => if(pedido.ingredientes() == plato.ingredientes()) {pedidos.remove(pedido)}})
    }
    method eliminarPedidoIncompleto(pedido){
        pedidos.remove(pedido)
    }
    method mostrarPedido(){
        if(pedidos.first() != null){
            pedidos.first().position(posiciones.first())
            game.addVisual(pedidos.first())
        }
    }
}

class Entrega {
    method verificarObjetoEntrega(objeto){
        if(!objeto.esEmplatable()) {self.verificarPlato(objeto)}
    }
    method verificarPlato(plato) {
        if(self.encontrarCoincidencia(plato)) {
            listaPedidos.eliminarPedidoCompletado(plato)
            contadorPedidos.aumentarContador()
        }
    }
    method encontrarCoincidencia(plato) = listaPedidos.pedidos().any({pedido => plato.ingredientes() == pedido.ingredientes()})
}

class Pedido {
    var property position
    var property image
    const property ingredientes = #{}
    const puntaje = 10
    method agregarse() {listaPedidos.pedidos().add(self)}
    var property tiempo = 30
    method reducirTiempo() {tiempo -= 1}
    method verificarTiempo() {if(tiempo <= 0) {listaPedidos.eliminarPedidoIncompleto(self)}}
    method iniciar() {game.onTick(1000, "restar tiempo de pedido", {
        self.reducirTiempo()
        self.verificarTiempo()
    })}
=======
    method puedeCocinarse() = false
    method esPlato(objeto) = objeto.nombre() == "plato"
>>>>>>> a2c83f7a194866c1ba5723e9e3948db915d28fcc
}