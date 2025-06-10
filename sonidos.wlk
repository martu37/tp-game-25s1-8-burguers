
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

object soundProducer {

  var provider = game

  method provider(_provider){
    provider = _provider
  }

  method sound(audioFile) = provider.sound(audioFile)

}

object soundProviderMock {

  method sound(audioFile) = soundMock

}

object radio{
    const property position = game.at(17,3)
    const property image = null

    const property estaciones = ["cancion-1.mp3", "cancion-2.mp3", "cancion-3.mp3", "cancion-4.mp3", "cancion-5.mp3"]
    var property estacionActual = estaciones.first()
    const efectoRadio = game.sound("efectoRadio.mp3")
    const property cancion = game.sound(estacionActual)
    
    method inicializar() {
        game.addVisual(self)
        listasGlobales.objetos().add(self)
        estaciones.randomize()
        estacionActual = estaciones.first()
        game.sound(estacionActual).play()
    }
    method parar() = cancion.stop()
    method cambiarEstacion() {
        //cancion.pause()
        
        // Detener la canción actual si está sonando
        
        
        // Reproducir efecto de radio
        efectoRadio.play()
        
        // Avanzar al siguiente índice (circular)
        var indiceActual = estaciones.indexOf(estacionActual)
        var nuevoIndice = (indiceActual + 1) % estaciones.size()
        estacionActual = estaciones.get(nuevoIndice)
            
        // Obtener y reproducir la siguiente canción
        var cancion = game.sound(estacionActual)
        cancion.volume(0.8)
        cancion.play()

    }


    
}

