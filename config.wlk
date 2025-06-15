import chef.*
import colisiones.*
import niveles.*
import utensilios.*
import wollok.game.*
import recetas.*
import pedidos.*



object config {
    var property menuActivo = true

	method configurarTeclas() {
        //Teclas chef 1
        keyboard.w().onPressDo({chef1.irA(arriba)})
		keyboard.d().onPressDo({chef1.irA(derecha)})
		keyboard.a().onPressDo({chef1.irA(izquierda)})
		keyboard.s().onPressDo({chef1.irA(abajo)})
		keyboard.h().onPressDo({chef1.AoS()})
		keyboard.j().onPressDo({chef1.cortar()})
        // keyboard.k().onPressDo({radio.cambiarEstacion()})
        //Teclas chef 2
        keyboard.up().onPressDo({chef2.irA(arriba)})
		keyboard.right().onPressDo({chef2.irA(derecha)})
		keyboard.left().onPressDo({chef2.irA(izquierda)})
		keyboard.down().onPressDo({chef2.irA(abajo)})
		keyboard.o().onPressDo({chef2.AoS()})
		keyboard.p().onPressDo({chef2.cortar()})
	}

    method configurarTeclasMenu() {   
            keyboard.y().onPressDo({
                if(menuInicial.activo()){
                    tutorial.mostrar()
                }
                })
            keyboard.enter().onPressDo({
                if(menuInicial.activo()){
                        tutorial.ocultar()
                    }
                })
            keyboard.num1().onPressDo({
                if(menuInicial.activo()){
                    menuInicial.nivel1()
                }
                })
            keyboard.num2().onPressDo({
                if(menuInicial.activo()){
                    menuInicial.nivel2()
                }
                })

            keyboard.num3().onPressDo({
                if(menuInicial.activo()){
                    menuInicial.nivel3()
                }
                })
            keyboard.num4().onPressDo({
                if(menuInicial.activo()){
                    menuInicial.nivel4()
                }
                })
    }

    method configurarTeclasEntreNivel() {
        keyboard.alt().onPressDo({
            if(resumenNivel.activo()){
                resumenNivel.presionarTecla()
            }
        })
    }
}

object listasGlobales {
    const property objetos = []
	const property islas = []
    const property cajas = []
	const property tablasCortar = []
	const property hornallas = []
    var property i = 0 //solución parche a que no se pueda cocinar dos veces lo mismo 

    /*method inicializarColisiones() {
        islas.forEach({isla => isla.inicializar()})
        cajas.forEach({caja => caja.agregarse()})
    }*/

    method actI() {
        i += 1
    }

    method reset() {
        objetos.forEach({obj => game.removeVisual(obj)})
        objetos.clear()
        islas.clear()
        cajas.clear()
        //tablasCortar.clear()
        hornallas.clear()
        celdasOcupadas.posiciones().clear()
        chef1.reiniciar()
        pedidosActivos.recetasDisponibles().clear()
        menuInicial.nivelActual().pedidos().y(16)
    } 
}

object musicaFondo{
    const fondo = game.sound("fondoGente.mp3")
    const musica = game.sound("fondoOvercooked.mp3")
	method play(){
        
        fondo.shouldLoop(true)
        fondo.volume(0.6)
        fondo.play()
        
        musica.shouldLoop(true)
        musica.volume(0.12)
        musica.play()
	}

    method stop(){
        fondo.stop()
        musica.stop()
    }
}

object enManoAuxiliar{

	method enMano1(agarrando){
		agarrando.position(game.at(11,1))
		game.addVisual(agarrando)
		textoEnMano1.actualizarTexto(agarrando)

	}

    method enMano2(agarrando){
		agarrando.position(game.at(16,1))
		game.addVisual(agarrando)
		textoEnMano2.actualizarTexto(agarrando)

	}
		
}
class TextoEnMano{
	method position()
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

object textoEnMano1 inherits TextoEnMano {
    override method position() = game.at(11,0)
}

object textoEnMano2 inherits TextoEnMano {
    override method position() = game.at(16,0)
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

    var property cantidad = 5

    method aumentar(){
        cantidad -= 1
        if (cantidad <= 0) {
            cantidad = 0  // Asegurarnos que no muestre números negativos
            game.clear()//limpia todos los visuales
            listasGlobales.reset()
            
            resumenNivel.iniciar()
        }
    }

    method minutos() = self.dividir_y_truncar(cantidad, 60)
    method segundos_unidad() = cantidad%10
    method segundos_decenas() = self.dividir_y_truncar(cantidad, 10) % 6


    method dividir_y_truncar(dividendo, divisor) = (dividendo/divisor).truncate(0)
    method iniciar() {
        digito_4.cambiarImagen(self.segundos_unidad())
        digito_3.cambiarImagen(self.segundos_decenas())
        digito_2.cambiarImagen(self.minutos())
        game.onTick(1000, "disminuir cantidad", {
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

class TemporizadorPedidos {
    var property segundos = 30
    var property image = "barra_estado_1.png"
    var property position 
    var property idPedido = null
    var property pedido
    var property idTemporizador = null 

    method disminuir(){
        segundos -= 1
        if (segundos == 25){
            image = "barra_estado_2.png"
        }
        if (segundos == 20){
            image = "barra_estado_3.png"
        }
        if (segundos == 15){
            image = "barra_estado_4.png"
        }
        if (segundos == 10){
            image = "barra_estado_5.png"
        }
        if (segundos == 5){
            image = "barra_estado_6.png"
        }
        if (segundos == 0){
            image = "barra_estado_7.png"
            self.eliminarTemporizador()
            //aca se termino el tiempo, por lo tanto debería eliminar mi pedido

        }
    }

    method eliminarTemporizador(){
        game.removeVisual(self)
        game.removeTickEvent(idPedido)
        game.removeTickEvent(idTemporizador)
        pedido.removerPedido()
    } 

    method inicializar(id) {
        idPedido = id
        idTemporizador = "temporizador" + listasGlobales.i()
        listasGlobales.actI()
        game.addVisual(self)
        game.onTick(1000, idTemporizador, {
            self.disminuir()
        })
    }
}

object contadorPedidos {
    var property contador = 0
    method aumentarContador() {
        contador += 1
        cont_dig_1.cambiarImagen(contador)
        if(contador == 7){
            game.clear()//limpia todos los visuales
            listasGlobales.reset()
            resumenNivel.iniciar()
        }
    }
}

object cont_dig_1 {
    var property image = "cero_1.png"
    var property position =  game.at(6,1)
    const property imagenes = ["cero", "uno", "dos", "tres", "cuatro", "cinco", "seis", "siete", "ocho", "nueve"] 
    method cambiarImagen(pos) {image = self.imagenes().get(pos) + "_1.png"}
}

object cont_dig_2 {
    var property image = "siete_1.png"
    var property position = game.at(7,1)
}
