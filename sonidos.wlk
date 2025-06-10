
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
