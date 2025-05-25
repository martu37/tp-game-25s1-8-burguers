// Clases de ingredientes y sus estados
import config.*

<<<<<<< HEAD
class Verdura {
    //const property requiereCortePrevio   //tal vez esta que es solo para la cebolla se puede poner de atributo solo para ese objeto
    var property tiempoDeCorte = 5
    const property puedeCocinarse = false
    const property puedeCortarse = true
    var property estado = crudo


    method cortar(){
        if(puedeCortarse && estado == crudo){
            estado = listo //editado a listo
        }
    }

    method freir(){
        if(puedeCocinarse && estado == cortado){
=======
class Listos{
    var property estado = listo
    const property puedeCocinarse = false
    const property puedeCortarse = false

    method esEmplatable() = true
    method agregarse() {
        listasGlobales.objetos().add(self)
    }
}

class Carne{
    var property estado = crudo
    var property tiempoDeCoccion = 10
    const property puedeCocinarse = true
    const property puedeCortarse = false

    method freir(){
        if(puedeCocinarse && estado == crudo){
>>>>>>> rama-bruno
            estado = listo
        }
    }

    method agregarse() {
<<<<<<< HEAD
        listasGlobales.ingredientes().add(self)
=======
        ingredientes.listaIngredientes().add(self)
>>>>>>> rama-bruno
    }

    method sePuedeServir(){
        // if(estado == listo){}
    }
}

<<<<<<< HEAD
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

    method agregarse() {
        listasGlobales.ingredientes().add(self)
    }

    method sePuedeServir(){
        // if(estado == listo){}
    }
}

class Listos{
    var property estado = listo
    const property puedeCocinarse = false
    const property puedeCortarse = false

    method agregarse() {
        listasGlobales.ingredientes().add(self)
    }

    
}

class Pan inherits Listos{
    var property nombre = "Pan"
    var property position
    var property image = "pan-2.png"
}

class Queso inherits Listos{
    var property nombre = "Queso"
    var property position
    var property image = "queso.png"
}

class Paty inherits Carne{
    var property nombre = "Paty"
    var property position
    var property image = "patyCruda.png"
}

class Panceta inherits Carne{
    var property nombre = "Panceta"
    var property position
    var property image = "pancetaCruda.png"
}

class Tomate inherits Verdura{
    var property nombre = "Tomate"
    var property position
    var property image = "tomateCrudo.png"
}

class Lechuga inherits Verdura{
    var property nombre = "Lechuga"
    var property position
    var property image = "lechugaCruda.png"

    override method cortar() {
        super()
        image = "lechugaCortada.png"
    }
}

class Cebolla inherits Verdura{
    var property nombre = "Cebolla"
    var property position
    var property image = "cebollaCruda.png"
=======
class Verdura {
    // const property requiereCortePrevio   //tal vez esta que es solo para la cebolla se puede poner de atributo solo para ese objeto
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

    method agregarse() {
        ingredientes.listaIngredientes().add(self)
    }

    method sePuedeServir(){
        // if(estado == listo){}
    }
}

class Pan inherits Listos{
    var property nombre = "Pan"
    
    var property position
    var property image = "pan.png"
>>>>>>> rama-bruno
}

class Queso inherits Listos{
    var property nombre = "Queso"
    var property position
    var property image = "queso.png"
}

class Paty inherits Carne{
    var property nombre = "Paty"
    var property position
    //var property image = "paty.png"
}

class Panceta inherits Carne{
    var property nombre = "Panceta"
    var property position
    //var property image = "panceta.png"
}

class Tomate inherits Verdura{
    var property nombre = "Tomate"
    var property position
    //var property image = "tomate.png"
}

class Lechuga inherits Verdura{
    var property nombre = "Lechuga"
    var property position
    //var property image = "lechuga.png"
}

class Cebolla inherits Verdura{
    var property nombre = "Cebolla"
    var property position
    //var property image = "cebolla.png"
}

// Estados posibles de los ingredientes
object listo{}
object cortado{}
object cocinado{}
object crudo{}




object listo{}
object cortado{}
object cocinado{}
object crudo{}


//const pasta = new Pasta(puntaje = 10, position = game.at(9, 1))