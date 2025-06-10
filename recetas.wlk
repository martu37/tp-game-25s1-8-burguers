import ingredientes.*
import config.*
import niveles.*
import utensilios.*

class Recetas {
    var property position
    
    const property ingredientes = #{}
    var property pedidoActivo = true
    var property temporizador = null
    var property posY = null 

    method inicializar(y) {
        posY = y
        pedidosActivos.agregarPedido(self)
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
        pedidosActivos.recetasDisponibles().remove(self)
        menuInicial.nivelActual().pedidos().y(menuInicial.nivelActual().pedidos().y() + 4)
        game.schedule(5000, {menuInicial.nivelActual().pedidos().generarPedido(menuInicial.nivelActual().pedidos().platosPorNivel(),posY)})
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

object pedidosActivos {
    const property recetasDisponibles = []
    method agregarPedido(receta){recetasDisponibles.add(receta)}
    method eliminarRecetas(receta) {recetasDisponibles.remove(receta)}

    method eliminarPedidoCompletado(pedido) {
        pedido.temporizador().eliminarTemporizador()
    }
}

class Entrega {
    var property position
    method estadoActual() = false
    method inicializar() {
        game.onCollideDo(self, {objeto => self.verificarObjetoEntrega(objeto)})
    }
    
    method verificarObjetoEntrega(objeto){
        if(objeto.className() == "utensilios.Plato") {self.verificarPlato(objeto)}
    }
    
    method verificarPlato(plato) {
            if(!self.encontrarCoincidencia(plato).isEmpty()){
                pedidosActivos.eliminarPedidoCompletado(self.encontrarCoincidencia(plato).first())
                contadorPedidos.aumentarContador()
                listasGlobales.objetos().remove(plato)
                plato.image("tick.png")
                game.schedule(1800, {game.removeVisual(plato)})

            } else {
                plato.image("error.png")
                listasGlobales.objetos().remove(plato)
                game.schedule(1800, {game.removeVisual(plato)})
            }
    }
    
    //method encontrarCoincidencia(plato) = menu.recetasDisponibles().any({pedido => plato.ingredientes().difference(pedido.ingredientes())})
    method encontrarCoincidencia(plato) = pedidosActivos.recetasDisponibles().filter({receta => receta.ingredientes() == plato.ingredientesNombres()}).asList()
}




