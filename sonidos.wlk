
import config.*
import colisiones.*
import wollok.game.*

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
    var property estaciones = ["cancion-1.mp3", "cancion-2.mp3", "cancion-3.mp3", "cancion-4.mp3", "cancion-5.mp3"]
    const property position = game.at(17, 3)
    const property image = null
    var property estacionActual = null

    method inicializar(){
        estaciones.randomize()
        estacionActual = game.sound(estaciones.first())
        estacionActual.volume(0.5)
        estacionActual.play()
    }

    method stop(){
        estacionActual.stop()
    }

    method cambiarEstacion(){

    }

}
