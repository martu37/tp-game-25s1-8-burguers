// Clases de ingredientes y sus estados
class Ingrediente{
    var property nombre
    var property estado
    var property tiempoDePreparacion
    const property puedeCocinarse
    const property puedeCortarse
    const property requiereCortePrevio   //tal vez esta que es solo para la cebolla se puede poner de atributo solo para ese objeto

    method sePuedeServir(){

    }
}

const pan = new Ingrediente(nombre = "pan", estado = "listo", tiempoDePreparacion = 0, puedeCocinarse = false, puedeCortarse = false, requiereCortePrevio = false)
const paty = new Ingrediente(nombre = "paty", estado = "listo", tiempoDePreparacion = 0, puedeCocinarse = true, puedeCortarse = false, requiereCortePrevio = false)

object listo{}
object cortado{}
object cocinado{}

