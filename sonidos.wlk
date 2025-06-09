
import config.*
import colisiones.*

object sonidos{

    method cortar(){
        const sfxCortar = game.sound("pruebaSonidoCortar.mp3")
        sfxCortar.volume(0.4)
        sfxCortar.play()

    }

    method freir(){
        const sfxFreir = game.sound("frituraSFX.mp3")
        sfxFreir.volume(0.2)
        sfxFreir.play()
    }

    

}

object radio{
    const position = game.at(17,5)

    const c1 = game.sound("cancion-1.mp3")
    const c2 = game.sound("cancion-2.mp3")
    const c3 = game.sound("cancion-3.mp3")
    const c4 = game.sound("cancion-4.mp3")
    const c5 = game.sound("cancion-5.mp3")
    
    const efectoRadio = game.sound("")
    var cancionActual = null
    var indiceActual = -1
    const property listaCanciones = [c1, c2, c3, c4, c5]
    
    
    method reproduce() {
        // Detener la canción actual si está sonando
        if (cancionActual != null) {
            cancionActual.stop()
        }
        
        // Reproducir efecto de radio
        efectoRadio.play()
        
        // Avanzar al siguiente índice (circular)
        indiceActual = (indiceActual + 1) % listaCanciones.size()
            
        // Obtener y reproducir la siguiente canción
        cancionActual = listaCanciones[indiceActual]
        cancionActual.volume(0.6)
        cancionActual.play()
    }

    method agregarse() {
        celdasOcupadas.ocupar(position)
        listasGlobales.cajas().add(self)
    }
}