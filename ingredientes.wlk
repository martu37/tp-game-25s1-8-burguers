// Clases de ingredientes y sus estados
import config.*
import sonidos.*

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
    var property image = null
    const property esEmplatable = true
    
    method init() {
        self.inicializarEstados()
        estadoActual = crudo
        image = estadoImagenes.get(estadoActual)
    }
    
    method cambiarEstado(nuevoEstado) {
        if (estadoImagenes.containsKey(nuevoEstado)) {
            estadoActual = nuevoEstado
            image = estadoImagenes.get(nuevoEstado)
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
            sonidos.cortar()
            //image = nombre + "_cortandose.gif"
            game.onTick(2000, "cortar", {
                self.cambiarEstado(listo)
                game.removeTickEvent("cortar")
            })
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
            sonidos.freir()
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

    method init(){}
}

class Pan inherits Listos{
    var property nombre = "pan"
    var property image = "pan-3.png"
}

class Queso inherits Listos{
    var property nombre = "queso"
    var property image = "queso.png"
}

class Paty inherits Carne {
    override method init() {
        nombre = "paty"
        super()
    }
    
    override method inicializarEstados() {
        estadoImagenes.put(crudo, "patyCruda.png")
        estadoImagenes.put(listo, "patyCocinada.png")
    }
}

class Panceta inherits Carne{
    override method init() {
        nombre = "panceta"
        super()
    }
    
    override method inicializarEstados() {
        estadoImagenes.put(crudo, "pancetaCruda.png")
        estadoImagenes.put(listo, "pancetCocinada.png")
    }
}

class Tomate inherits Verdura {
    override method init() {
        nombre = "tomate"
        super()
    }
    
    override method inicializarEstados() {
        estadoImagenes.put(crudo, "tomateCrudo.png")
        estadoImagenes.put(listo, "tomateCortado.png")
    }
}

class Lechuga inherits Verdura{
    override method init(){
        nombre = "lechuga"
        super()
    }

    override method inicializarEstados(){
        estadoImagenes.put(crudo, "lechugaCruda-1.png")
        estadoImagenes.put(listo, "lechugaCortada-1.png")
    }
}

class Cebolla inherits Verdura {
    override method init() {
        nombre = "cebolla"
        super()
        puedeCocinarse = false  // Sobreescribimos porque la cebolla sí se puede freír
    }
    
    override method inicializarEstados() {
        estadoImagenes.put(crudo, "cebollaCruda.png")
        estadoImagenes.put(cortado, "cebollaCortada.png")
        estadoImagenes.put(listo, "cebollaCocinada.png")
    }
    
    override method cortar() {
        if (puedeCortarse && estadoActual == crudo) {
            sonidos.cortar()
            game.onTick(2000, "cortar", {
                self.cambiarEstado(cortado)
                game.removeTickEvent("cortar")
            })
            puedeCocinarse = true
            
        }
    }
    
    method freir() {
        if (puedeCocinarse && estadoActual == cortado) {
            sonidos.freir()
            game.onTick(2000, "freir", {
                self.cambiarEstado(listo)
                game.removeTickEvent("freir")
            })
            puedeCocinarse = false
            
        }
    }
    
    // Método que verifica si puede pasar al siguiente estado
    method puedeProcesar(proceso) {
        return (proceso == "cortar" && estadoActual == crudo) ||
               (proceso == "freir" && estadoActual == cortado) ||
               (proceso == "emplatar" && estadoActual == cocinado)
    }
}



