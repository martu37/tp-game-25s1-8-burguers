import wollok.game.*
import colisiones.*
object chef1 {
    var property position = game.origin()
    var property orientacion = null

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

    /*method interactuar() {
        const npcCercano = nPCs.nonMC().findOrElse({npc => position.distance(npc.position()) <= 2},{null}) //El findOrElse en lugar de solo find se utiliza para evitar el mensaje de error cuando no encuentra algo en la terminal
        if (npcCercano != null){
            npcCercano.image("personaje1.gif")
            game.onTick(2000, "restaurar", {npcCercano.image("NPC1.png") game.removeTickEvent("restaurar")})
        }
    }*/
}