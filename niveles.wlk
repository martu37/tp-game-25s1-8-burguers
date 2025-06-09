// Plantilla con metas y tiempo común (?
import wollok.game.*
import chef.*
import config.*
import utensilios.*
import ingredientes.*
import recetas.*


object menuInicial {
    var property activo = true 

    method iniciar() {
        activo = true
        game.addVisual(menuImagen)
        config.configurarTeclasMenu()
        
    }

    method nivel1(){
        activo = false
        config.menuActivo(false)
        game.removeVisual(menuImagen)
        musicaFondo.play()
        contador.cantidad(180)
        nivelPrueba.iniciar()
        nivelPrueba.inicializar()
    }
}

class Niveles{
    const property cajas = #{}
    const property mesas = []

    

    method iniciarNivel(){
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


        //Cestos de Basura -> se agrega a la lista de mesas
        //const basurero1 = new CestoBasura(position = game.at(4, 7))

        



        self.agregarCajas()
        self.mostrarCajas()
        self.agregarMesas()
        game.addVisual(textoEnMano)
        contador.inicializar()      
    }


    method agregarCajas(){cajas.forEach({caja => caja.agregarse()})}
    method mostrarCajas(){cajas.forEach({caja => game.addVisual(caja)})}
    method agregarMesas(){mesas.forEach({mesa => game.addVisual(mesa) mesa.inicializar()})}

    method inicializar(){
        config.configurarTeclas()
        game.addVisual(chef1)

        //hacer que las mesas del fondo tengan colisiones y sean "usables"
        const mesaFondo = new IslasFondo(position = game.at(1, 3))
        mesaFondo.inicializar()
    }
}
object nivel1 inherits Niveles{
    //Nivel 1 (facil)
    // burgas -> pan-paty , pan-paty-queso
    override method iniciarNivel(){
        cajas.clear()
        mesas.clear()
        menu.recetasDisponibles().clear()

        const receta_1 = new Receta(ingredientes = #{"Pan", "Queso", "Paty"})
        const receta_2 = new Receta(ingredientes = #{"Pan", "Paty"})
        menu.agregarRecetas(receta_1)
        menu.agregarRecetas(receta_2)


        const Isla1 = new IslasConHornalla(position=game.at(5,13))
        const Isla2 = new Islas(position=game.at(5,7))
        const Isla3 = new IslasConTabla(position=game.at(8,7))
        



        const cajaPan = new CajaPan (position=game.at(1,6))
        const cajaPaty = new CajaPaty (position=game.at(1,8))
        const cajaQueso = new CajaQueso (position=game.at(1,14))
        const cajaPan2 = new CajaPan (position=game.at(11,3))
        cajas.add(cajaPan)
        cajas.add(cajaPan2)
        cajas.add(cajaPaty)
        cajas.add(cajaQueso)







    }



    
}

object nivel2{

}


object nivelPrueba inherits Niveles {


    method iniciar(){
        cajas.clear()
        mesas.clear()
        /*
        const mesa1 = new Islas(position = game.at(8,11))
        game.addVisual(mesa1)
        listasGlobales.islas().add(mesa1)
        const tabla1 = new IslasConTabla(position = game.at(5,11))
        listasGlobales.islas().add(tabla1)
        */
        // Fin islas 
        //Declaración de mesas
        const mesa1 = new Islas(position = game.at(8, 10))
        mesas.add(mesa1)
        const mesa2 = new IslasConTabla(position = game.at(5, 10))
        mesas.add(mesa2)
        const mesa3 = new IslaCostado(position = game.at(4, 8))
        mesas.add(mesa3)
        const mesa4 = new IslasConHornalla(position = game.at(11,10))
        mesas.add(mesa4)
        const mesa5 = new IslaAbajo(position = game.at(5,6))
        mesas.add(mesa5)
        const codo1 = new CodoAbajoDerecha(position = game.at(12,7))
        const codo2 = new CodoArribaDerecha(position = game.at(12, 5))
        const codo3 = new CodoArribaIzquierda(position = game.at(14,5))
        const codo4 = new CodoAbajoIzquierda(position = game.at(14,7))
        mesas.add(codo1)
        mesas.add(codo2)
        mesas.add(codo3)
        mesas.add(codo4)


        // Crear recetas disponibles durante el nivel
        const receta_1 = new Receta(ingredientes = #{"Pan", "Queso", "Paty"})
        const receta_2 = new Receta(ingredientes = #{"Pan", "Paty"})
        // Agregar recetas disponibles al menu del nivel
        menu.agregarRecetas(receta_1)
        menu.agregarRecetas(receta_2)
        // Agregar spawns de ingredientes
        const cajaPan = new CajaPan(position = game.at(8,15))
        const pilaPlato1 = new CajaPlato(position = game.at(9,18))
        const pilaPlato2 = new CajaPlato(position = game.at(15,18))
        const pilaPlato3 = new CajaPlato(position = game.at(3,3))
        const cajaL = new CajaLechuga(position = game.at(11,15))
        const cajaT = new CajaTomate(position=game.at(12,15))
        const cajaC = new CajaCebolla(position=game.at(13,15))
        const cajaQ = new CajaQueso(position=game.at(14,15))
        const cajaP = new CajaPaty(position=game.at(10, 15))
        // Mostrar cajas
        cajas.add(pilaPlato1)
        cajas.add(pilaPlato2)
        cajas.add(pilaPlato3)
        cajas.add(cajaPan)
        cajas.add(cajaL)
        cajas.add(cajaT)
        cajas.add(cajaC)
        cajas.add(cajaQ)
        cajas.add(cajaP)
        const basurero1 = new CestoBasura(position = game.at(4, 7))
        mesas.add(basurero1)
        
        game.addVisual(textoEnMano)
        contador.inicializar()
        
        
       
        
        
        
    }

    override method inicializar(){
        config.configurarTeclas()
        game.addVisual(chef1)

        //hacer que las mesas del fondo tengan colisiones y sean "usables"
        const mesaFondo = new IslasFondo(position = game.at(1, 3))
        mesaFondo.inicializar()
    }

    //method agregarCajas(){cajas.forEach({caja => caja.agregarse()})}
    //method mostrarCajas(){cajas.forEach({caja => game.addVisual(caja)})}
    //method agregarMesas(){mesas.forEach({mesa => game.addVisual(mesa) mesa.inicializar()})}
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
    override method image() = "tutorial-2.gif"
    
}

object resumenNilvel{
    var property activo = true 
    var property mostrando = null 

    method iniciar() {
        
        config.configurarTeclasEntreNivel()

        if(contadorPedidos.contador() == 7){
            mostrando = entreNivelSuperado
            mostrando.mostrar()
        } else {
            mostrando = entreNivelFallido
            mostrando.mostrar()
            }
    }

    method presionarTecla() {
        mostrando.ocultar()
        mostrando = null
        activo = false
    } 
}

object entreNivelSuperado inherits Desplegables {
    override method image() =  "prueba-entre-nivel-superado-1.jpg"
}

object entreNivelFallido inherits Desplegables {
    override method image() = "prueba-entre-nivel-fallido-1.jpg"
    
}