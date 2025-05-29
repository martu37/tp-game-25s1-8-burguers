// Clases de ingredientes y sus estados
import config.*

class Verdura {
    //const property requiereCortePrevio   //tal vez esta que es solo para la cebolla se puede poner de atributo solo para ese objeto
    var property tiempoDeCorte = 5
    const property puedeCocinarse = false
    const property puedeCortarse = true
    var property estado = crudo
    var property esEmplatable = false


    method cortar(){
        if(puedeCortarse && estado == crudo){
            estado = listo //editado a listo
            esEmplatable = true
        }
    }

    method freir(){
        if(puedeCocinarse && estado == cortado){
            estado = listo
        }

        
    }

    method esEmplatable() = true
    
    method agregarse() {
        listasGlobales.objetos().add(self)
    }

    method sePuedeServir(){
        // if(estado == listo){}
    }
}

class Carne{
    var property estado = crudo
    var property tiempoDeCoccion = 10
    const property puedeCocinarse = true
    const property puedeCortarse = false
    var property esEmplatable = false

    method freir(){
        if(puedeCocinarse && estado == crudo){
            estado = listo
        }
    }

    method agregarse() {
        listasGlobales.objetos().add(self)
    }

    method sePuedeServir(){
        // if(estado == listo){}
    }
}

class Listos{
    var property estado = listo
    const property puedeCocinarse = false
    const property puedeCortarse = false
    var property esEmplatable = false

    method agregarse() {
        listasGlobales.objetos().add(self)
    }

    
}

class Pan inherits Listos{
    var property nombre = "Pan"
    var property position
    var property image = "pan-3.png"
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

    override method freir(){
        super()
        image = "patyCocinada.png"
    }
}

class Panceta inherits Carne{
    var property nombre = "Panceta"
    var property position
    var property image = "pancetaCruda.png"

    override method freir(){
        super()
        image = "pancetaCocinada.png"
    }
}

class Tomate inherits Verdura{
    var property nombre = "Tomate"
    var property position
    var property image = "tomateCrudo.png"

    override method cortar() {
        super()
        image = "tomateCortado.png"
    }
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
}

// Estados posibles de los ingredientes
object listo{}
object cortado{}
object cocinado{}
object crudo{}

