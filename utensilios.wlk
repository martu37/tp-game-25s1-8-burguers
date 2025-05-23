// Sartén, islas, cajas, tabla, plato, mostrador
import wollok.game.*
import colisiones.*
import ingredientes.*

//Clases caja para instanciar ingredientes
class Cajas {
    const property position
    var ingrediente = null
    
    method image() 

    method agregarse() {
        celdasOcupadas.ocupar(position)
    }

    method generar(personaje) {
<<<<<<< HEAD
        game.addVisual(ingrediente)
        ingrediente.agregarse()
    }
}

class CajaPan inherits Cajas {
    override method image() = "box.png"

    override method generar(personaje){
        ingrediente = new Pan(position = personaje.position())
        super(personaje)
    }
   
=======
        const queso = new Paty(position = personaje.position())
        game.addVisual(queso)
        queso.agregarse()
    }
}



object isla {
    var property position = game.at(8, 10)
    var property image = "prueba-isla-3.png"
>>>>>>> rama-combinada
}

class CajaQueso inherits Cajas {
   override method image() = "box.png"

    override method generar(personaje){
        ingrediente = new Queso(position = personaje.position())
        super(personaje)
    }
}

class CajaPaty inherits Cajas {
    //override method image() = "caja-queso.png"

    override method generar(personaje){
        ingrediente = new Paty(position = personaje.position())
        super(personaje)
    }
}

class CajaPanceta inherits Cajas {
    //override method image() = "caja-queso.png"

    override method generar(personaje){
        ingrediente = new Panceta(position = personaje.position())
        super(personaje)
    }  
}

class CajaTomate inherits Cajas {
    //override method image() = "caja-queso.png"

    override method generar(personaje){
        ingrediente = new Tomate(position = personaje.position())
        super(personaje)
    }
}

class CajaLechuga inherits Cajas {
    //override method image() = "caja-queso.png"

    override method generar(personaje){
        ingrediente = new Lechuga(position = personaje.position())
        super(personaje)
    }
}

class CajaCebolla inherits Cajas {
    //override method image() = "caja-queso.png"

    override method generar(personaje){
        ingrediente = new Cebolla(position = personaje.position())
        super(personaje)
    }
}
//Clases Islas con diferentes utensilios
class Islas {
    var property position
    const property posicionesReales = [position.up(1),position.up(1).right(1),position.up(1).right(2)] 
    
    method image() = "prueba-isla-4.png"

    method agregarseAbajo() {
        celdasOcupadas.ocupar(position)
        celdasOcupadas.ocupar(position.up(1))
        celdasOcupadas.ocupar(position.up(1).right(1))
        celdasOcupadas.ocupar(position.right(1))
        celdasOcupadas.ocupar(position.up(1).right(2))
        celdasOcupadas.ocupar(position.right(2))
    }
}
class IslasConTabla inherits Islas{
    const property posicionTabla = position.up(1).right(1)

    override method image() = "prueba-isla-tabla-2.png"
}

