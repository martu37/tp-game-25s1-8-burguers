import chef.*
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
    //nuevo
    var property nombreAgarrando = null // se usa para poder actualizar el chef agarrando cosas, y las sartenes
    var property dentroDe = null // se usa para saber dentro de que sarten o plato esta el ingrediente. 
    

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
            
            game.onTick(2500, "cortar_" + self, {
                self.cambiarEstado(listo)
                game.removeTickEvent("cortar_" + self)
            })
        }
    }
}

class Carne inherits Ingrediente {
    var property tiempoDeCoccion = 6000


    override method init() {
        puedeCocinarse = true
        puedeCortarse = false
        super()
    }
    
    method freir() {
        if (puedeCocinarse) {
            const eventoId = "freir" + self.toString() + listasGlobales.i()
            listasGlobales.actI()
            sonidos.freir()
            game.onTick(tiempoDeCoccion, eventoId,{
                self.cambiarEstado(listo)
                nombreAgarrando = "paty_cocido"
                dentroDe.actualizarImagen()
                game.removeTickEvent(eventoId)
            })
            puedeCocinarse = false
        }
    }
}

class Listos {
     // se usa para poder actualizar el chef agarrando cosas, y las sartenes
    var property estado = listo
    const property puedeCocinarse = false
    const property puedeCortarse = false
    var property esEmplatable = true
    var property position = null
    const property estadoActual = listo 

    method agregarse() {
        listasGlobales.objetos().add(self)
    }

    

    method init(){}
}

class Pan inherits Listos{
    var property nombre = "pan"
    var property image = "pan-3.png"
    var property nombreAgarrando = "pan"
    
}

class Queso inherits Listos{
    var property nombre = "queso"
    var property image = "queso.png"
    var property nombreAgarrando = "queso"
}

class Paty inherits Carne {
    

    override method init() {
        nombre = "paty"
        nombreAgarrando = "paty_crudo"
        puedeCortarse = false
        super()
    }
    
    override method inicializarEstados() {
        estadoImagenes.put(crudo, "patyCruda.png")
        estadoImagenes.put(listo, "patyCocinada.png")
    }
}

class Tomate inherits Verdura {
    override method init() {
        nombre = "tomate"
        nombreAgarrando = "tomate"
        super()
    }

    override method cortar(){
        super()
        nombreAgarrando = "tomate_cortado"
    }
    
    override method inicializarEstados() {
        estadoImagenes.put(crudo, "tomateCrudo.png")
        estadoImagenes.put(listo, "tomateCortado.png")
    }
}

class Lechuga inherits Verdura{
    override method init(){
        nombre = "lechuga"
        nombreAgarrando = "lechuga"
        super()
    }

    override method inicializarEstados(){
        estadoImagenes.put(crudo, "lechugaCruda-1.png")
        estadoImagenes.put(listo, "lechugaCortada-1.png")
    }

    override method cortar() {
        super()
        nombreAgarrando = "lechuga_cortada"
    }
}

class Cebolla inherits Verdura {
    override method init() {
        nombre = "cebolla"
        nombreAgarrando = "cebolla"
        super()
        puedeCocinarse = false  // Sobreescribimos porque la cebolla sí se puede freír
    }
    
    override method inicializarEstados() {
        estadoImagenes.put(crudo, "cebollaCruda-1.png")
        estadoImagenes.put(cortado, "cebollaCortada-1.png")
        estadoImagenes.put(listo, "cebollaCocinada.png")
    }
    
    override method cortar() {
        if (puedeCortarse && estadoActual == crudo) {
            sonidos.cortar()
            game.onTick(2000, "cortar", {
                self.cambiarEstado(cortado)
                nombreAgarrando = "cebolla_crudo"
                game.removeTickEvent("cortar")
            })
            puedeCocinarse = true
            
        }
    }
    
    method freir() {
        if (puedeCocinarse && estadoActual == cortado) {
            sonidos.freir()
            const eventoId = "freir" + self.toString() + listasGlobales.i()
            listasGlobales.actI()
            game.onTick(6000, eventoId, {
                self.cambiarEstado(listo)
                nombreAgarrando = "cebolla_cocido"
                dentroDe.actualizarImagen()
                game.removeTickEvent(eventoId)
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



