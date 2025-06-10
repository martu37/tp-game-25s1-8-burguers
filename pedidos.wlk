import recetas.*
// Cliente, pedidos y validación de entregas
class Pedidos{
    var property y = 16 //posicion en Y
    method dificultadNivel()

    method platosPorNivel() 

    method iniciar()

    method generarPedido(cantRecetas,yAct) {
        const indice = self.dificultadNivel().randomUpTo(cantRecetas).truncate(0) // 0 a 4 = 5 recetas posibles
        var receta
        if(yAct != y){
            y = yAct
        }
        
        if (indice == 0) {receta = new Receta1(position = game.at(0, y)) y-=5}
        else if (indice == 1) {receta = new Receta2(position = game.at(0, y)) y-=5}
        else if (indice == 2) {receta = new Receta3(position = game.at(0, y)) y-=5}
        else if (indice == 3) {receta = new Receta4(position = game.at(0, y)) y-=5}
        else {receta = new Receta5(position = game.at(0, y)) y-=5}

        receta.inicializar(y+5)
    } 
}

object pedidosNivel1 inherits Pedidos {
    override method platosPorNivel() = 2
    override method dificultadNivel() = 0 //hace que la minima receta que pueda aparecer sea la 0, la cual es muy facil

    override method iniciar() {
        self.generarPedido(self.platosPorNivel(),y)
        game.schedule(10000, {self.generarPedido(self.platosPorNivel(),y)})
        game.schedule(20000, {self.generarPedido(self.platosPorNivel(),y)})
    }
}

object pedidosNivel2 inherits Pedidos {
    override method platosPorNivel() = 3
    override method dificultadNivel() = 0 //hace que la minima receta que pueda aparecer sea la 0, la cual es muy facil

    override method iniciar() {
        self.generarPedido(self.platosPorNivel(),y)
        game.schedule(10000, {self.generarPedido(self.platosPorNivel(),y)})
        game.schedule(20000, {self.generarPedido(self.platosPorNivel(),y)})
    }
}

object pedidosNivel3 inherits Pedidos {
    override method platosPorNivel() = 4
    override method dificultadNivel() = 1 //hace que la minima receta que pueda aparecer sea la 1, la cual es fácil

    override method iniciar() {
        self.generarPedido(self.platosPorNivel(),y)
        game.schedule(10000, {self.generarPedido(self.platosPorNivel(),y)})
        game.schedule(20000, {self.generarPedido(self.platosPorNivel(),y)})
    }
}

object pedidosNivel4 inherits Pedidos {
    override method platosPorNivel() = 5
    override method dificultadNivel() = 2 //hace que la minima receta que pueda aparecer sea la 2, la cual tiene su complejidad

    override method iniciar() {
        self.generarPedido(self.platosPorNivel(),y)
        game.schedule(10000, {self.generarPedido(self.platosPorNivel(),y)})
        game.schedule(20000, {self.generarPedido(self.platosPorNivel(),y)})
    }
}