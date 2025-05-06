import chef.*
import colisiones.*

object config {

	method configurarTeclas() {
        keyboard.w().onPressDo({chef1.irA(arriba)})
		keyboard.d().onPressDo({chef1.irA(derecha)})
		keyboard.a().onPressDo({chef1.irA(izquierda)})
		keyboard.s().onPressDo({chef1.irA(abajo)})
		//keyboard.c().onPressDo({chef1.interactuar()})
	}
}