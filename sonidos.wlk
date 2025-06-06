object sonidos{

    method cortar(){
        game.sound("pruebaSonidoCortar.mp3").play()
    }

    method musicaFondo(){
        const cancion = game.sound("fondoOvercooked.mp3")
        cancion.shouldLoop(true)
        cancion.volume(0.15)
        cancion.play()
    }

}