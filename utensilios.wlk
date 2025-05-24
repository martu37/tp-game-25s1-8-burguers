// Sartén, islas, cajas, tabla, plato, mostrador
import wollok.game.*
import colisiones.*
import ingredientes.*
import config.*

//Clases caja para instanciar ingredientes
class Cajas {
    var property position
    var ingrediente = null
    
    method image() 

    method agregarse() { // Guarda la posicion para marcarla como ocupada
        celdasOcupadas.ocupar(position)
        listasGlobales.cajas().add(self)
    }

    method generar(personaje) {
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

    method agregarseAbajo() { // Agregar toda la hitbox de la isla a las celdas ocupadas (3x2)
        celdasOcupadas.ocupar(position)
        celdasOcupadas.ocupar(position.up(1))
        celdasOcupadas.ocupar(position.up(1).right(1))
        celdasOcupadas.ocupar(position.right(1))
        celdasOcupadas.ocupar(position.up(1).right(2))
        celdasOcupadas.ocupar(position.right(2))
    }
}
class IslasConTabla inherits Islas{ // Hereda de Islas pero modifica la imagen para que tenga tabla
    const property posicionTabla = position.up(1).right(1)

    override method image() = "prueba-isla-tabla-2.png"
}

class CajaPlato inherits Cajas {
    override method image() = "box-plato.png"

    override method generar(personaje) {
        const plato = new Plato(position = personaje.position())
        game.addVisual(plato)
        plato.agregarse()
    }
}

const hola = new CajaPlato(position = game.at(2,5))

class Plato {
    const image = "plato.png"
    var property position
    const ingredientes = #{}

    method esEmplatable() = false
    method agregarIngrediente(ingrediente){ingredientes.add(ingrediente)}
    method agregarse(){listasGlobales.objetos().add(self)}
}

