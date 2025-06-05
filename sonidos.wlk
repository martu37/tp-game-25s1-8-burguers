object musicaFondo{

    method play(){
        const musica = game.sound("fondoOvercooked.mp3")
        musica.shouldLoop(true)
        musica.volume(0.15)
        musica.play()
    }
    

}