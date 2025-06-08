import chef.*
import colisiones.*
import niveles.*
import utensilios.*
import wollok.game.*

object config {

	method configurarTeclas() {
        keyboard.w().onPressDo({chef1.irA(arriba)})
		keyboard.d().onPressDo({chef1.irA(derecha)})
		keyboard.a().onPressDo({chef1.irA(izquierda)})
		keyboard.s().onPressDo({chef1.irA(abajo)})
		keyboard.h().onPressDo({chef1.AoS()})
		keyboard.j().onPressDo({chef1.cortar()})
	}
}

object listasGlobales {
    const property objetos = []
	const property islas = []
    const property cajas = []
	const property tablasCortar = []
	const property hornallas = []

    /*method inicializarColisiones() {
        islas.forEach({isla => isla.inicializar()})
        cajas.forEach({caja => caja.agregarse()})
    }*/
}

object musicaFondo{
	method play(){
        const cancion = game.sound("fondoOvercooked.mp3")
        cancion.shouldLoop(true)
        cancion.volume(0.15)
        cancion.play()
	}
}

object enManoAuxiliar{

	method enMano(agarrando){
		agarrando.position(game.at(16,1))
		game.addVisual(agarrando)
		textoEnMano.actualizarTexto(agarrando)

	}
		
}
object textoEnMano{
	method position() = game.at(16,0)
	method textColor() = "#ffffff00"

	method actualizarTexto(receptor){
		
		if(receptor.nombre() == "plato" and !receptor.nombresEnPlato().isEmpty()){
			text = "plato, " + receptor.nombresEnPlato().join(", ")
		}else{
		text = receptor.nombre()
		}
	}
	
	var property text = " "
}
