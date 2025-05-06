import wollok.game.*
import colisiones.*
import utensilios.*

object chef1 {
    var property position = game.origin()
    var property orientacion = null
    var property agarrando = null 

    method image(){
        return "character_1.png"
    }

    method irA(direccion){
        const nuevaPosicion = direccion.siguiente(position)
        if(!celdasOcupadas.estaOcupada(nuevaPosicion) and zonaValida.dentroDelLimite(nuevaPosicion)){
            position = nuevaPosicion
            orientacion = direccion
        }
    }

    method cortar() {
        const tabla = posicionesMuebles.muebles().findOrElse({npc => position.distance(npc.position()) <= 2},{null}) //El findOrElse en lugar de solo find se utiliza para evitar el mensaje de error cuando no encuentra algo en la terminal
        if (tabla != null){
            tabla.image("cocina1.png")
            game.onTick(2000, "restaurar", {tabla.image("isla3.png") game.removeTickEvent("restaurar")})
        }
    }

    method agarrar() {
        const ingrediente = posicionesMuebles.muebles().findOrElse({mueble => position.distance(mueble.position()) <= 2},{null}) // Se utiliza muebles provisoriamente
        agarrando = ingrediente
        game.removeVisual(ingrediente)
    }
    method soltar() {
        agarrando.position(position) 
        game.addVisual(agarrando)
        agarrando = null
    }

    method AoS(){if(agarrando == null) self.agarrar() else self.soltar()}
}