import chef.*
import colisiones.*
import niveles.*

object config {

	method configurarTeclas() {
        keyboard.w().onPressDo({chef1.irA(arriba)})
		keyboard.d().onPressDo({chef1.irA(derecha)})
		keyboard.a().onPressDo({chef1.irA(izquierda)})
		keyboard.s().onPressDo({chef1.irA(abajo)})
		keyboard.h().onPressDo({chef1.AoS()})
<<<<<<< HEAD
		keyboard.j().onPressDo({chef1.cortar()})
	}
}

object listasGlobales {
    var property ingredientes = []
	const property islas = []
    const property cajas = []
	const property tablasCortar = []

    method inicializarColisiones() {
        islas.forEach({isla => isla.inicializar()})
=======
		//keyboard.j().onPressDo({chef1.cortar()})
		keyboard.k().onPressDo({chef1.sacarItem()})
	}
}

object ingredientes {
    var property listaIngredientes = []
}

object listasGlobales {
	const property islas = []
    const property cajas = []
	const property objetos = []

    method inicializarColisiones() {
        islas.forEach({isla => isla.agregarseAbajo()})
>>>>>>> rama-bruno
        cajas.forEach({caja => caja.agregarse()})
    }
}