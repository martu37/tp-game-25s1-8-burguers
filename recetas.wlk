import ingredientes.*
import config.*
import niveles.*

class Recetas {
    var property position
    
    const property ingredientes = #{}
    var property pedidoActivo = true
    var property temporizador = null
    var property posY = null 

    method inicializar(y) {
        posY = y
        menu.agregarPedido(self)
        game.addVisual(self)
        temporizador = new TemporizadorPedidos(position = position.down(1),pedido = self)
        const id = "remover_" + listasGlobales.i()
        listasGlobales.actI()
        temporizador.inicializar(id)
        game.onTick(30000, id, {
            self.removerPedido()
            game.removeTickEvent(id)
        })
    }

    method image()

    method removerPedido() {
        game.removeVisual(self)
        pedidoActivo = false
        menu.eliminarRecetas(self)
        menuInicial.nivelActual().pedidos().y(menuInicial.nivelActual().pedidos().y() + 4)
        game.schedule(5000, {menuInicial.nivelActual().pedidos().generarPedido(menuInicial.nivelActual().pedidos().platosXnivel(),posY)})
    } 
}

class Receta1 inherits Recetas {
    override method image() = "receta-paty.png"

    override method inicializar(y){
        ingredientes.add("paty")
        ingredientes.add("pan")
        super(y)
    }
}

class Receta2 inherits Recetas {
    override method image() = "receta-paty-queso.png"

    override method inicializar(y){
        ingredientes.add("paty")
        ingredientes.add("pan")
        ingredientes.add("queso")
        super(y)
    }
}

class Receta3 inherits Recetas {
    override method image() = "receta-paty-queso-cebolla.png"

    override method inicializar(y){
        ingredientes.add("paty")
        ingredientes.add("pan")
        ingredientes.add("queso")
        ingredientes.add("cebolla")
        super(y)
    }
}

class Receta4 inherits Recetas {
    override method image() = "receta-paty-lechuga-tomate.png"

    override method inicializar(y){
        ingredientes.add("paty")
        ingredientes.add("pan")
        ingredientes.add("lechuga")
        ingredientes.add("tomate")
        super(y)
    }
}

class Receta5 inherits Recetas {
    override method image() = "receta-paty-queso-lechuga-tomate-1.png"

    override method inicializar(y){
        ingredientes.add("paty")
        ingredientes.add("pan")
        ingredientes.add("queso")
        ingredientes.add("tomate")
        ingredientes.add("lechuga")
        super(y)
    }
}

object menu{
    const property recetasDisponibles = []
    method agregarPedido(receta){recetasDisponibles.add(receta)}
    method eliminarRecetas(receta) {recetasDisponibles.remove(receta)} 
    method eliminarPedidoCompletado(plato) {
        recetasDisponibles.forEach({pedido => if(pedido.ingredientes() == plato.ingredientes()) {recetasDisponibles.remove(pedido)}})
        game.removeVisual(plato)
    }
}

class Entrega {
    var property position = game.at(18,10)
    method inicializar() {
        game.whenCollideDo(self, {objeto => self.verificarObjetoEntrega(objeto)})
    }
    method verificarObjetoEntrega(objeto){
        if(!objeto.esEmplatable()) {game.removeVisual(objeto)}
    }
    /*
    method verificarPlato(plato) {
        if(self.encontrarCoincidencia(plato)) {
            menu.eliminarPedidoCompletado(plato)
            contadorPedidos.aumentarContador()
            game.removeVisual(plato)
        }
    }
    */
    method encontrarCoincidencia(plato) = menu.recetasDisponibles().any({pedido => plato.ingredientes().difference(pedido.ingredientes())})
}




