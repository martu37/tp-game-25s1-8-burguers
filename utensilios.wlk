import config.*
// Sartén, islas, cajas, tabla, plato, mostrador
import wollok.game.*
import colisiones.*
import ingredientes.*

//Clases caja para instanciar ingredientes
class Cajas {
    const property position
    var property ingrediente = null
    
    method image() 

    method agregarse() {
        celdasOcupadas.ocupar(position)
        listasGlobales.cajas().add(self)
    }

    method generar(personaje) {
        game.addVisual(ingrediente)
        ingrediente.agregarse()
    }
}

class CajaPan inherits Cajas {
    override method image() = "caja_pan.jpeg"

    override method generar(personaje){
        ingrediente = new Pan(position = personaje.position())
        super(personaje)
    }
   
}

class CajaQueso inherits Cajas {
   override method image() = "caja_queso.jpeg"

    override method generar(personaje){
        ingrediente = new Queso(position = personaje.position())
        super(personaje)
    }
}

class CajaPaty inherits Cajas {
    override method image() = "caja_paty.jpeg"

    override method generar(personaje){
        ingrediente = new Paty(position = personaje.position())
        super(personaje)
    }
}

class CajaPanceta inherits Cajas {
    override method image() = "caja_panceta.jpeg"

    override method generar(personaje){
        ingrediente = new Panceta(position = personaje.position())
        super(personaje)
    }  
}

class CajaTomate inherits Cajas {
    override method image() = "caja_tomate.jpeg"

    override method generar(personaje){
        ingrediente = new Tomate(position = personaje.position())
        super(personaje)
    }
}

class CajaLechuga inherits Cajas {
    override method image() = "caja_lechuga.jpeg"

    override method generar(personaje){
        ingrediente = new Lechuga(position = personaje.position())
        super(personaje)
    }
}

class CajaCebolla inherits Cajas {
    override method image() = "caja_cebolla.jpeg"

    override method generar(personaje){
        ingrediente = new Cebolla(position = personaje.position())
        super(personaje)
    }
}
//Clases Islas con diferentes utensilios
class Islas {
    var property position
    var property posicionesReales = []
    
    method image() = "prueba-isla-4.png"

    method inicializar() {
        celdasOcupadas.ocupar(position)
        celdasOcupadas.ocupar(position.up(1))
        celdasOcupadas.ocupar(position.up(1).right(1))
        celdasOcupadas.ocupar(position.right(1))
        celdasOcupadas.ocupar(position.up(1).right(2))
        celdasOcupadas.ocupar(position.right(2))
        posicionesReales = [position.up(1),position.up(1).right(1),position.up(1).right(2)]
    }
}

class IslaCostado inherits Islas {
    override method image() = "prueba-isla-izquierda-2.png"

    override method inicializar() {
        celdasOcupadas.ocupar(position)
        celdasOcupadas.ocupar(position.up(1))
        celdasOcupadas.ocupar(position.up(2))
        celdasOcupadas.ocupar(position.up(3))
        posicionesReales = [position.up(1),position.up(2),position.up(3),position.up(4)]
    }
}

class IslaAbajo inherits Islas {
    //override method image() = "prueba-isla-abajo.png"

    override method inicializar() {
        super()
        posicionesReales = [position,position.right(1),position.right(2)]
    }
}

class IslasConTabla inherits Islas{
    const property posicionTabla = position.up(1).right(1)
// Acá se debería implementar el sonido cuando se realiza una acción frente a esta isla? (martu)
    override method image() = "prueba-isla-tabla-2.png"
}

class IslasConHornalla inherits Islas {
    const property posicionHornallas = [position.up(1),position.up(1).right(2)] 

    override method image() = "prueba-isla-horna-1.png"
}

class CajaPlato inherits Cajas {
    override method image() = "caja_plato2.jpeg"

    override method generar(personaje) {
        const plato = new Plato(position = personaje.position())
        game.addVisual(plato)
        plato.agregarse()
    }
}

class Plato {
    const property image = "plato3.png"
    var property position
    const ingredientes = #{}

    method esEmplatable() = false
    method agregarIngrediente(ingrediente){ingredientes.add(ingrediente)}
    method agregarse(){listasGlobales.objetos().add(self)}
}


class Basurero{
    const property image = "basurero.jpeg"
    var property position

    method tirar(){
        
    }
}

