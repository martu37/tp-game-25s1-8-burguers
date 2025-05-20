// Clases de ingredientes y sus estados
import pruebas.*

class Ingrediente{
    var property nombre
    var property estado
    var property tiempoDeCorte = 5
    var property tiempoDeCoccion = 10
    const property puedeCocinarse
    const property puedeCortarse

    var property position
    var property image
    

    method sePuedeServir(){
        // if(estado == listo){}
    }

    method agregarse() {
        vegetales.listaVegetales().add(self)
    }
}

class Verdura inherits Ingrediente{
    const property requiereCortePrevio   //tal vez esta que es solo para la cebolla se puede poner de atributo solo para ese objeto
    method cortar(){
        if(puedeCortarse && estado == "crudo"){
            estado = "cortado"
        }
    }

    method freir(){
        if(puedeCocinarse && estado == "cortado"){
            estado = "listo"
        }
    }
}

class Carne inherits Ingrediente{
    method freir(){
        if(puedeCocinarse && estado == "crudo"){
            estado = "listo"
        }
    }
    

}

class Listos{
    var property estado = estados.listo()
    var property nombre 
    var property position
    var property image

    method agregarse() {
        vegetales.listaVegetales().add(self)
    }
}



const pan = new Listos(nombre = "pan", position =game.at(3,5), image="hamburguesa.png")
//const queso = new Listos(nombre = "queso", position=game.at(,), image="")

//const paty = new Carne(nombre = "paty", estado = "crudo", puedeCocinarse = true, puedeCortarse = false, position =game.at(,), image="")
//const panceta = new Carne(nombre = "panceta", estado = "crudo", puedeCocinarse = true, puedeCortarse = false, position =game.at(,), image="")

//const tomate = new Verdura(nombre = "tomate", estado = "crudo", puedeCocinarse = false, puedeCortarse = true, requiereCortePrevio = false, position =game.at(,), image="")
//const lechuga = new Verdura(nombre = "lechuga", estado = "crudo", puedeCocinarse = false, puedeCortarse = true, requiereCortePrevio = false, position =game.at(,), image="")
//const cebolla = new Verdura(nombre = "cebolla", estado = "crudo", puedeCocinarse = true, puedeCortarse = true, requiereCortePrevio = true, position =game.at(,), image="")


object estados{
    const property listo = "listo"
    const property cortado = "cortado"
    const property cocinado = "cocinado"
    const property crudo = "crudo"
}



//const pasta = new Pasta(puntaje = 10, position = game.at(9, 1))