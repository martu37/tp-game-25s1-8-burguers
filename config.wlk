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
	const property tablasCortar = [game.at(1,11),game.at(18, 16)]
	const property hornallas = []

    /*method inicializarColisiones() {
        islas.forEach({isla => isla.inicializar()})
        cajas.forEach({caja => caja.agregarse()})
    }*/
}

object musicaFondo{
	method play(){
        const cancion = game.sound("overcookednivel146.wav")
        cancion.shouldLoop(false)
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

object contador {
        const digito_1 = new Digito(position=game.at(1,1))
        const digito_2 = new Digito_dinamico(position=game.at(2,1))
        const digito_3 = new Digito_dinamico(position=game.at(3,1))
        const digito_4 = new Digito_dinamico(position=game.at(4,1))

        method inicializar() {
            game.addVisual(digito_1)
            game.addVisual(digito_2)
            game.addVisual(digito_3)
            game.addVisual(digito_4)
            self.iniciar()
        }

    var property cantidad = 108
    method aumentar(){
        cantidad -= 1
        if (cantidad <= 0) {
            cantidad = 0  // Asegurarnos que no muestre números negativos
            //game.stop()
        }
    }

    method minutos() = self.dividir_y_truncar(cantidad, 60)
    method segundos_unidad() = cantidad%10
    method segundos_decenas() = self.dividir_y_truncar(cantidad, 10) % 6


    method dividir_y_truncar(dividendo, divisor) = (dividendo/divisor).truncate(0)
    method iniciar() {game.onTick(1000, "disminuir cantidad", {
        self.aumentar()
        digito_4.cambiarImagen(self.segundos_unidad())
        digito_3.cambiarImagen(self.segundos_decenas())
        digito_2.cambiarImagen(self.minutos())
    })}


}

class Digito {
    const property position
    var property image = "cero_1.png"
}

class Digito_dinamico inherits Digito {
    const property imagenes = ["cero", "uno", "dos", "tres", "cuatro", "cinco", "seis", "siete", "ocho", "nueve"] 
    method cambiarImagen(pos) {image = self.imagenes().get(pos) + "_1.png"}
}

object contadorPedidos {
    var property contador = 0
    method aumentarContador() {
        contador += 1
        self.actualizar_digitos()
    }
    method calcularUnidades() = contador%10
    method calcularDecenas() = self.dividir_y_truncar(contador, 10) 
    method dividir_y_truncar(dividendo, divisor) = (dividendo/divisor).truncate(0)
    method actualizar_digitos() {
        cont_dig_2.cambiarImagen(self.calcularUnidades())
        cont_dig_1.cambiarImagen(self.calcularDecenas())
    }
}