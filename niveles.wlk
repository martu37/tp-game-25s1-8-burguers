import pedidos.*
// Plantilla con metas y tiempo común (?
import wollok.game.*
import chef.*
import config.*
import utensilios.*
import ingredientes.*
import recetas.*
import sonidos.*


object menuInicial {
    var property activo = true 
    var property nivelActual = null

    method siguienteNivel() {
        game.addVisual(menuImagen) // aux
        if(nivelActual.className() == "niveles.nivel1"){
            self.nivel2()
        } else if(nivelActual.className() == "niveles.nivel2"){
            nivelActual = nivel3
            self.nivel3()
        } else if(nivelActual.className() == "niveles.nivel3"){
            nivelActual = nivel4
            self.nivel4()
        } else if(nivelActual.className() == "niveles.nivel4"){
            nivelActual = self
            self.iniciar()
        }
    }
    method elegirNivel1() {
        nivelActual = nivel1
    } 

    method elegirNivel2() {
        nivelActual = nivel2
    } 

    method elegirNivel3() {
        nivelActual = nivel3
    } 

    method elegirNivel4() {
        nivelActual = nivel4
    } 

    method iniciar() {
        activo = true
        game.addVisual(menuImagen)
        config.configurarTeclasMenu()
        
    }

    method nivel1(){
        self.elegirNivel1()
        activo = false
        config.menuActivo(false)
        game.removeVisual(menuImagen)
        musicaFondo.play()
        contador.cantidad(210)
        nivel1.iniciarNivel()
        nivel1.inicializar()
    }

    method nivel2(){
        self.elegirNivel2()
        activo = false
        config.menuActivo(false)
        game.removeVisual(menuImagen)
        musicaFondo.play()
        contador.cantidad(210)
        nivel2.iniciarNivel()
        nivel2.inicializar()
    }

    method nivel3() {
        self.elegirNivel3()
        activo = false
        config.menuActivo(false)
        game.removeVisual(menuImagen)
        musicaFondo.play()
        contador.cantidad(300)
        nivel3.iniciarNivel()
        nivel3.inicializar()
    }

    method nivel4() {
        self.elegirNivel4()
        self.elegirNivel3()
        activo = false
        config.menuActivo(false)
        game.removeVisual(menuImagen)
        musicaFondo.play()
        contador.cantidad(240)
        nivel4.iniciarNivel()
        nivel4.inicializar()
    }
    
}

class Niveles{
    const property cajas = #{}
    const property mesas = []

    method pedidos() 

    method iniciarNivel(){
        // Reinicia la posición del chef
        //Se asegura que los atributos estén limpios cuando comienza el juego
        //cajas.clear()
        //mesas.clear()


        //Recetas del nivel
        //const receta_2 = new Receta(ingredientes = #{"Pan", "Paty"})
        //menu.agregarRecetas(receta_2)


        //Tipos de islas -> IslasConTabla , IslaCostado, IslaConHornalla, IslaAbajo, Codos
        //const mesa1 = new Islas(position = game.at(8, 10))
        // agregar con función add a lista de mesas


        //Tipos de cajas -> CajaPan, CajaPaty, CajaQueso, CajaTomate, CajaLechuga, CajaTomate
        // const cajaT = new CajaTomate(position=game.at(12,15))
        //Estos están modelados ajustados a las mesas del boardGround
        const pilaPlato1 = new CajaPlato(position = game.at(9,18))
        const pilaPlato2 = new CajaPlato(position = game.at(15,18))
        const pilaPlato3 = new CajaPlato(position = game.at(3,3))
        cajas.add(pilaPlato1)
        cajas.add(pilaPlato2)
        cajas.add(pilaPlato3)

        //Agregar las zonas de entrega
        const entrega = new Entrega(position=game.at(18,12))
        game.addVisual(entrega)
        entrega.inicializar()
        const entrega2 = new Entrega(position = game.at(18,11))
        game.addVisual(entrega2)
        entrega2.inicializar()
        const entrega3 = new Entrega(position = game.at(18,10))
        game.addVisual(entrega3)
        entrega3.inicializar()
        
        listasGlobales.tablasCortar().add(game.at(17,3))        // radio
        //radio.inicializar()
        listasGlobales.tablasCortar().add(game.at(1,11))
        listasGlobales.tablasCortar().add(game.at(18,16))

        //Cestos de Basura -> se agrega a la lista de mesas
        //const basurero1 = new CestoBasura(position = game.at(4, 7))

        game.addVisual(cont_dig_1)
        game.addVisual(cont_dig_2)



        self.agregarCajas()
        self.mostrarCajas()
        self.agregarMesas()
        game.addVisual(textoEnMano1)
        game.addVisual(textoEnMano2)
        contador.inicializar()      
    }


    method agregarCajas(){cajas.forEach({caja => caja.agregarse()})}
    method mostrarCajas(){cajas.forEach({caja => game.addVisual(caja)})}
    method agregarMesas(){mesas.forEach({mesa => game.addVisual(mesa) mesa.inicializar()})}

    method inicializar(){
        self.pedidos().iniciar()
        config.configurarTeclas()
        //hacer que las mesas del fondo tengan colisiones y sean "usables"
        const mesaFondo = new IslasFondo(position = game.at(1, 3))
        mesaFondo.inicializar()
    }
}
object nivel1 inherits Niveles{
    override method pedidos() = pedidosNivel1 // cambiar a 1
    //Nivel 1 (facil)
    // burgas -> pan-paty , pan-paty-queso
    override method iniciarNivel(){
        cajas.clear()
        mesas.clear()
        pedidosActivos.recetasDisponibles().clear()

        
        const isla4 = new Islas(position=game.at(8,13))
        const isla1 = new Islas(position=game.at(5,13))
        const isla2 = new Islas(position=game.at(5,7))
        const isla3 = new IslasConTabla(position=game.at(8,7))
        const isla5 = new IslasConHornalla(position=game.at(11,13))
        
        mesas.add(isla1)
        mesas.add(isla2)
        mesas.add(isla3)
        mesas.add(isla4)
        mesas.add(isla5)
        



        const cajaPan = new CajaPan (position=game.at(1,6))
        const cajaPaty = new CajaPaty (position=game.at(1,8))
        const cajaQueso = new CajaQueso (position=game.at(1,14))
        const cajaPan2 = new CajaPan (position=game.at(11,3))
        cajas.add(cajaPan)
        cajas.add(cajaPan2)
        cajas.add(cajaPaty)
        cajas.add(cajaQueso)

        super()

        chef1.init(game.at(2,4)) //inicializa al chef y le asigna su posición
        chef2.init(game.at(3,4)) // idem arriba
    }



    
}

object nivel2 inherits Niveles{
    
    override method pedidos() = pedidosNivel2
    override method iniciarNivel(){
        
        cajas.clear()
        mesas.clear()
        pedidosActivos.recetasDisponibles().clear()




        const isla1 = new Islas(position=game.at(2,12))
        const isla2 = new IslasConHornalla(position=game.at(5,12))
        const isla3 = new IslasConTabla(position=game.at(7,7))
        const isla4 = new Islas(position=game.at(10,7))
        mesas.add(isla1)
        mesas.add(isla2)
        mesas.add(isla3)
        mesas.add(isla4)

        const cajaLechuga = new CajaLechuga (position=game.at(12,15))
        const cajaTomate = new CajaTomate (position=game.at(13,15))
        const cajaQueso = new CajaQueso (position=game.at(14,15))
        const cajaPan = new CajaPan (position=game.at(11,3))
        const cajaPan2 = new CajaPan (position=game.at(1,7))
        const cajaPaty = new CajaPaty (position=game.at(4,18))
        cajas.add(cajaPan)
        cajas.add(cajaPan2)
        cajas.add(cajaLechuga)
        cajas.add(cajaQueso)
        cajas.add(cajaTomate)
        cajas.add(cajaPaty)

        super()
        chef1.init(game.at(2,4)) //inicializa al chef y le asigna su posición
        chef2.init(game.at(3,4)) // idem arriba
    }


}

object nivel3 inherits Niveles{
    override method pedidos() = pedidosNivel3
    override method iniciarNivel(){

        cajas.clear()
        mesas.clear()
        pedidosActivos.recetasDisponibles().clear()
        //Islas
        const mesa1 = new IslaAbajo(position = game.at(3,8))
        const mesa2 = new IslaAbajoHornalla(position = game.at(5,8))
        const mesa3 = new IslaAbajo(position = game.at(8,8))
        const mesa4 = new IslaAbajoTabla(position = game.at(11,8))
        const codo1 = new CodoArribaIzquierda(position = game.at(14,8))
        const mesa5 = new IslaCostado(position = game.at(15,9))
        const codo2 = new CodoAbajoIzquierda(position = game.at(14,13))
        const mesa6 = new IslaAbajo(position = game.at(11,14))
        const mesa7 = new IslaAbajo(position = game.at(8,14))
        const codo3 = new CodoAbajoDerecha(position = game.at(6,13))
        const basura = new CestoBasura(position=game.at(7,13))
        const mesa8 = new IslaCostadoHornalla(position = game.at(12,10))

        //Activar Islas (el orden importa)
        mesas.add(mesa1)
        mesas.add(mesa3)
        mesas.add(mesa2)
        mesas.add(mesa4)
        mesas.add(mesa5)
        mesas.add(codo1)
        mesas.add(codo2)
        mesas.add(mesa6)
        mesas.add(mesa7)
        mesas.add(codo3)
        mesas.add(mesa8)
        mesas.add(basura)

        //Cajas
        const cajaCeb = new CajaCebolla(position = game.at(13,13))
        const cajaPat = new CajaPaty(position = game.at(14,13))
        const cajaLechu = new CajaLechuga(position = game.at(17,17))
        const cajaTomat = new CajaTomate(position = game.at(2,17))
        const cajaP = new CajaPan(position = game.at(2,8))
        const cajaQ = new CajaQueso(position = game.at(3,17))

        //Activa cajas
        cajas.add(cajaCeb)
        cajas.add(cajaPat)
        cajas.add(cajaLechu)
        cajas.add(cajaTomat)
        cajas.add(cajaP)
        cajas.add(cajaQ)



        super()
        chef1.init(game.at(2,4)) //inicializa al chef y le asigna su posición
        chef2.init(game.at(3,4)) // idem arriba
    }
}

object nivel4 inherits Niveles {
  override method pedidos() = pedidosNivel4
  override method iniciarNivel(){
        cajas.clear()
        mesas.clear()
        pedidosActivos.recetasDisponibles().clear()

        //Islas
        const mesa1 = new IslaAbajo(position = game.at(2,6))
        const mesa2 = new IslaAbajo(position = game.at(5,6))
        const mesa4 = new IslaCostadoHornalla(position = game.at(9,10))
        const mesa3 = new IslaCostado(position = game.at(9,7))
        const codo1 = new CodoArribaIzquierda(position = game.at(8,6))
        const codo2 = new CodoAbajoIzquierda(position = game.at(8,16))
        const basura = new CestoBasura(position = game.at(9,15))
        const mesa5 = new IslaAbajoHornalla(position = game.at(5,17))
        const mesa6 = new IslaAbajoTabla(position = game.at(2,17))
        
        
        const mesa7 = new IslaAbajo(position = game.at(8,14))
        const codo3 = new CodoAbajoDerecha(position = game.at(6,13))
        const mesa8 = new IslaCostadoHornalla(position = game.at(12,10))

        //Activar Islas (el orden importa)
        mesas.add(mesa1)
        mesas.add(mesa2)
        mesas.add(mesa4)
        mesas.add(mesa3)
        mesas.add(codo1)
        mesas.add(codo2)
        mesas.add(basura)
        mesas.add(mesa6)
        mesas.add(mesa5)
        

        //Cajas
        
        const cajaCeb = new CajaCebolla(position = game.at(2,5))
        const cajaPat = new CajaPaty(position = game.at(10,16))
        const cajaLechu = new CajaLechuga(position = game.at(10,7))
        const cajaTomat = new CajaTomate(position = game.at(8,7))
        const cajaP = new CajaPan(position = game.at(17,9))
        const cajaQ = new CajaQueso(position = game.at(2,7))

        //Activa cajas
        cajas.add(cajaCeb)
        cajas.add(cajaPat)
        cajas.add(cajaLechu)
        cajas.add(cajaTomat)
        cajas.add(cajaP)
        cajas.add(cajaQ)
        
        super()
        chef1.init(game.at(2,4)) //inicializa al chef y le asigna su posición
        chef2.init(game.at(3,4)) // idem arriba
    }
}




object menuImagen {
    const property image = "prueba-menu-1.jpg"
    const property position = game.at(0,0) 
}

class Desplegables {
    const property position = game.at(0, 0) 
    var property mostrando = false 

    method image() 

    method mostrar() {
        if (!mostrando){
            game.addVisual(self)
            mostrando = true
        }
    }

    method ocultar() {
        game.removeVisual(self)
        mostrando = false
    }
  
}

object tutorial inherits Desplegables{
    override method image() = "tutorial-3.gif"
    
}

object resumenNivel{
    var property activo = null 
    var property mostrando = null
    var property nivelPasado = null

    method iniciar() {
        activo = true
        config.configurarTeclasEntreNivel()
        
        

        if(contadorPedidos.contador() == 7){
            mostrando = entreNivelSuperado
            mostrando.mostrar()
            nivelPasado = true
        } else {
            mostrando = entreNivelFallido
            mostrando.mostrar()
            nivelPasado = false
        }
        game.addVisual(cont_dig_1)
        cont_dig_1.position(game.at(12,12))
    }

    method presionarTecla() {
        musicaFondo.stop()
        cont_dig_1.position(game.at(6,1))
        game.removeVisual(cont_dig_1)
        contadorPedidos.contador(0)
        cont_dig_1.cambiarImagen(0)
        mostrando.ocultar()
        mostrando = null
        activo = false
        if(nivelPasado){
            menuInicial.siguienteNivel()
        } else{
            menuInicial.iniciar()
        }
        
    } 
}

object entreNivelSuperado inherits Desplegables {
    override method image() =  "prueba-entre-nivel-superado-2.jpg"
}

object entreNivelFallido inherits Desplegables {
    override method image() = "prueba-entre-nivel-fallido-4.jpg"
    
}