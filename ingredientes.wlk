// Clases de ingredientes y sus estados
class Ingrediente{
    var property nombre
    var property estado
    var property tiempoDeCorte = 5
    var property tiempoDeCoccion = 10
    const property puedeCocinarse
    const property puedeCortarse
    

    method sePuedeServir(){
        // if(estado == listo){}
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
    var property nombre
    var property estado = estados.listo()
}



const pan = new Listos(nombre = "pan")
const queso = new Listos(nombre = "queso")

const paty = new Carne(nombre = "paty", estado = "crudo", puedeCocinarse = true, puedeCortarse = false)
const panceta = new Carne(nombre = "panceta", estado = "crudo", puedeCocinarse = true, puedeCortarse = false)

const tomate = new Verdura(nombre = "tomate", estado = "crudo", puedeCocinarse = false, puedeCortarse = true, requiereCortePrevio = false)
const lechuga = new Verdura(nombre = "lechuga", estado = "crudo", puedeCocinarse = false, puedeCortarse = true, requiereCortePrevio = false)
const cebolla = new Verdura(nombre = "cebolla", estado = "crudo", puedeCocinarse = true, puedeCortarse = true, requiereCortePrevio = true)


object estados{
    const property listo = "listo"
    const property cortado = "cortado"
    const property cocinado = "cocinado"
    const property crudo = "crudo"
}



