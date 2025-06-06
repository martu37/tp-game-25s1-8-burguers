// Clases de ingredientes y sus estados
import config.*

//Estados de los ingredientes
object crudo {}
object cortado {}
object cocinado {}
object listo {}

class Ingrediente {
    var property nombre = null
    var property position = null
    var property puedeCocinarse = null
    var property puedeCortarse = null
    var property estadoImagenes = new Dictionary()
    var property estadoActual = null
    var property imagenActual = null
    const property esEmplatable = true
    
    method init() {
        self.inicializarEstados()
        estadoActual = crudo
        imagenActual = estadoImagenes.get(estadoActual)
    }
    
    method cambiarEstado(nuevoEstado) {
        if (estadoImagenes.containsKey(nuevoEstado)) {
            estadoActual = nuevoEstado
            imagenActual = estadoImagenes.get(nuevoEstado)
        }
    }
    
    method agregarse(lista) {
        lista.objetos().add(self)
    }
    
    method sePuedeServir() = estadoActual == listo
    
    method inicializarEstados() {
        null.error("Implementar en subclases")
    }

    method agregarse() {
        listasGlobales.objetos().add(self)
    }
}

class Verdura inherits Ingrediente {
    var property tiempoDeCorte = 5
    
    override method init() {
        puedeCocinarse = false
        puedeCortarse = true
        super()
    }
    
    method cortar() {
        if (puedeCortarse && estadoActual == crudo) {
            self.cambiarEstado(listo)
        }
    }
}

class Carne inherits Ingrediente {
    var property tiempoDeCoccion = 10
    
    override method init() {
        puedeCocinarse = true
        puedeCortarse = false
        super()
    }
    
    method freir() {
        if (puedeCocinarse && estadoActual == crudo) {
            self.cambiarEstado(listo)
        }
    }
}

class Listos {
    var property estado = listo
    const property puedeCocinarse = false
    const property puedeCortarse = false
    var property esEmplatable = true
    var property position = null

    method agregarse() {
        listasGlobales.objetos().add(self)
    }
}

class Pan inherits Listos{
    var property nombre = "Pan"
    var property image = "pan-3.png"
}

class Queso inherits Listos{
    var property nombre = "Queso"
    var property image = "queso.png"
}

class Paty inherits Carne {
    override method init() {
        nombre = "Paty"
        super()
    }
    
    override method inicializarEstados() {
        estadoImagenes.put(crudo, "patyCruda.png")
        estadoImagenes.put(listo, "patyCocinada.png")
    }
}

class Panceta inherits Carne{
    override method init() {
        nombre = "Panceta"
        super()
    }
    
    override method inicializarEstados() {
        estadoImagenes.put(crudo, "pancetaCruda.png")
        estadoImagenes.put(listo, "pancetCocinada.png")
    }
}

class Tomate inherits Verdura {
    override method init() {
        nombre = "Tomate"
        super()
    }
    
    override method inicializarEstados() {
        estadoImagenes.put(crudo, "tomateCrudo.png")
        estadoImagenes.put(listo, "tomateCortado.png")
    }
}

class Lechuga inherits Verdura{
    override method init(){
        nombre = "Lechuga"
        super()
    }

    override method inicializarEstados(){
        estadoImagenes.put(crudo, "lechugaCruda.png")
        estadoImagenes.put(listo, "lechugaCortada.png")
    }
}

class Cebolla inherits Verdura {
    override method init() {
        nombre = "Cebolla"
        super()
        puedeCocinarse = true  // Sobreescribimos porque la cebolla sí se puede freír
    }
    
    override method inicializarEstados() {
        estadoImagenes.put(crudo, "cebollaCruda.png")
        estadoImagenes.put(cortado, "cebollaCortada.png")
        estadoImagenes.put(listo, "cebollaFrita.png")
    }
    
    override method cortar() {
        if (puedeCortarse && estadoActual == crudo) {
            self.cambiarEstado(cortado)
        }
    }
    
    method freir() {
        if (puedeCocinarse && estadoActual == cortado) {
            self.cambiarEstado(listo)
        }
    }
    
    // Método que verifica si puede pasar al siguiente estado
    method puedeProcesar(proceso) {
        return (proceso == "cortar" && estadoActual == crudo) ||
               (proceso == "freir" && estadoActual == cortado) ||
               (proceso == "emplatar" && estadoActual == cocinado)
    }
}



