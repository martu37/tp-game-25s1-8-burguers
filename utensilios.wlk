// Sartén, tabla, plato, mostrador
import wollok.game.*
import colisiones.*
import ingredientes.*
import pruebas.*
import chef.*
import recetas.*

//Clases caja para instanciar ingredientes
class Cajas {
    const property position
    var ingrediente = null
    
    method image() 

    method agregarse() {
        celdasOcupadas.ocupar(position)
    }

    method generar(personaje) {
        game.addVisual(ingrediente)
        ingrediente.agregarse()
    }
}

class cajaPan inherits Cajas {
    override method image() = "box.png"

    override method generar(personaje){
        ingrediente = new Pan(position = personaje.position())
        super(personaje)
    }
   
}

class cajaQueso inherits Cajas {
   override method image() = "box.png"

    override method generar(personaje){
        ingrediente = new Queso(position = personaje.position())
        super(personaje)
    }
}

class cajaPaty inherits Cajas {
    //override method image() = "caja-queso.png"

    override method generar(personaje){
        ingrediente = new Paty(position = personaje.position())
        super(personaje)
    }
}

class cajaPanceta inherits Cajas {
    //override method image() = "caja-queso.png"

    override method generar(personaje){
        ingrediente = new Panceta(position = personaje.position())
        super(personaje)
    }  
}

class cajaTomate inherits Cajas {
    //override method image() = "caja-queso.png"

    override method generar(personaje){
        ingrediente = new Tomate(position = personaje.position())
        super(personaje)
    }
}

class cajaLechuga inherits Cajas {
    //override method image() = "caja-queso.png"

    override method generar(personaje){
        ingrediente = new Lechuga(position = personaje.position())
        super(personaje)
    }
}

class cajaCebolla inherits Cajas {
    override method image() = "lobo_abajo.png"

    override method generar(personaje){
        ingrediente = new Cebolla(position = personaje.position())
        super(personaje)
    }
}

class cajaPlatos inherits Cajas {
    override method image() = "plato.png"
}

object isla {
    var property position = game.at(8, 10)
    var property image = "prueba-isla-3.png"
}
/*object hornalla {
    var property position = game.at(9, 10)
    var property image = "cocina3-grande.png"
    
}*/

object tablaCortar {
    method position() = game.at(8, 11) 
    method image() = "prueba-tabla-corte-4.png"
}

object posicionesMuebles {
    const property muebles = [isla]

    method inicializar() {
        muebles.forEach({objeto => celdasOcupadas.ocupar(objeto.position())})
    }
}

object plato {
    const property ingredientes = #{}

    method agregarIngrediente(ingrediente){ingredientes.add(ingrediente)}
    
    // Verificar si en el menu hay alguna receta igual a la del plato
    /*
    method verificarReceta(){ 
        return menu.recetasDisponibles().any({receta => receta.ingredientes() == self.ingredientes()})
    }
    */
}