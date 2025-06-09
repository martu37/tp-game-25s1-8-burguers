import recetas.*
// Cliente, pedidos y validación de entregas
class Pedidos{
    var property y = 16

    method platosXnivel() 

    method iniciar()

    method generarPedido(n,yAct) {
        const indice = 0.randomUpTo(n).truncate(0) // 0 a 4 = 5 recetas posibles
        var receta
        if(yAct != y){
            y = yAct
        }
        
        if (indice == 0) {receta = new Receta1(position = game.at(0, y)) y-=4}
        else if (indice == 1) {receta = new Receta2(position = game.at(0, y)) y-=4}
        else if (indice == 2) {receta = new Receta3(position = game.at(0, y)) y-=4}
        else if (indice == 3) {receta = new Receta4(position = game.at(0, y)) y-=4}
        else {receta = new Receta5(position = game.at(0, y)) y-=4}

        receta.inicializar(y+4)
    } 
}

object pedidosNivel1 inherits Pedidos {
    override method platosXnivel() = 2

    override method iniciar() {
        self.generarPedido(self.platosXnivel(),y)
        game.schedule(10000, {self.generarPedido(self.platosXnivel(),y)})
        game.schedule(20000, {self.generarPedido(self.platosXnivel(),y)})
    }
}

object pedidosNivel2 inherits Pedidos {
    override method platosXnivel() = 3

    override method iniciar() {
        self.generarPedido(self.platosXnivel(),y)
        game.schedule(10000, {self.generarPedido(self.platosXnivel(),y)})
        game.schedule(20000, {self.generarPedido(self.platosXnivel(),y)})
    }
}

object pedidosNivel3 inherits Pedidos {
    override method platosXnivel() = 4

    override method iniciar() {
        self.generarPedido(self.platosXnivel(),y)
        game.schedule(10000, {self.generarPedido(self.platosXnivel(),y)})
        game.schedule(20000, {self.generarPedido(self.platosXnivel(),y)})
    }
}

object pedidosNivel4 inherits Pedidos {
    override method platosXnivel() = 4

    override method iniciar() {
        self.generarPedido(self.platosXnivel(),y)
        game.schedule(10000, {self.generarPedido(self.platosXnivel(),y)})
        game.schedule(20000, {self.generarPedido(self.platosXnivel(),y)})
    }
}