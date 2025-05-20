// Clases de ingredientes y sus estados
import pruebas.*

class Pan inherits Listos{
    var property nombre = "Pan"
    
    var property position
    var property image = "pan-1.png"
}

class Queso inherits Listos{
    var property nombre = "Queso"
    var property position
    var property image = "queso.png"
}

class Paty inherits Carne{
    var property nombre = "Paty"
    var property estado = crudo
    var property tiempoDeCoccion = 10
    const property puedeCocinarse = true
    const property puedeCortarse = false
    var property position
    //var property image = "queso.png"
}

class Panceta inherits Carne{
    var property nombre = "Panceta"
    var property position
    //var property image = "queso.png"
}

class Tomate inherits Verdura{
    var property nombre = "Panceta"
    var property position
    //var property image = "queso.png"
}

class Lechuga inherits Verdura{
    var property nombre = "Panceta"
    var property position
    //var property image = "queso.png"
}



class Ingrediente{
    var property nombre
    var property estado = listo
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

class Verdura {
    const property requiereCortePrevio   //tal vez esta que es solo para la cebolla se puede poner de atributo solo para ese objeto
    var property tiempoDeCorte = 5
    const property puedeCocinarse = false
    const property puedeCortarse = true
    var property estado = crudo


    method cortar(){
        if(puedeCortarse && estado == crudo){
            estado = cortado
        }
    }

    method freir(){
        if(puedeCocinarse && estado == cortado){
            estado = listo
        }
    }
}

class Carne{
    var property estado = crudo
    var property tiempoDeCoccion = 10
    const property puedeCocinarse = true
    const property puedeCortarse = false

    method freir(){
        if(puedeCocinarse && estado == crudo){
            estado = listo
        }
    }
    

}

class Listos{
    var property estado = listo
    const property puedeCocinarse = false
    const property puedeCortarse = false

    method agregarse() {
        vegetales.listaVegetales().add(self)
    }
}




//const pan = new Listos(nombre = "pan", position =game.at(3,5), image="hamburguesa.png")
//const queso = new Listos(nombre = "queso", position=game.at(,), image="")

//const paty = new Carne(nombre = "paty", estado = "crudo", puedeCocinarse = true, puedeCortarse = false, position =game.at(,), image="")
//const panceta = new Carne(nombre = "panceta", estado = "crudo", puedeCocinarse = true, puedeCortarse = false, position =game.at(,), image="")

//const tomate = new Verdura(nombre = "tomate", estado = "crudo", puedeCocinarse = false, puedeCortarse = true, requiereCortePrevio = false, position =game.at(,), image="")
//const lechuga = new Verdura(nombre = "lechuga", estado = "crudo", puedeCocinarse = false, puedeCortarse = true, requiereCortePrevio = false, position =game.at(,), image="")
//const cebolla = new Verdura(nombre = "cebolla", estado = "crudo", puedeCocinarse = true, puedeCortarse = true, requiereCortePrevio = true, position =game.at(,), image="")



object listo{}
object cortado{}
object cocinado{}
object crudo{}


//const pasta = new Pasta(puntaje = 10, position = game.at(9, 1))