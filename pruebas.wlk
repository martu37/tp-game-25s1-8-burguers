import wollok.game.*

object tomate {
    var property image = "morron_rojo.png"
    var property position = game.at(5, 5)
    var property estado = entero

    method cortar() {
        estado = cortado
        image = "morron_amarillo.png"
    }
}

object vegetales {
    var property listaVegetales = [tomate]
}
object entero {}

object cortado {}