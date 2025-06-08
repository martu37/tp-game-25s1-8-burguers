// Plantilla con metas y tiempo común (?
import wollok.game.*
import chef.*
import config.*
import utensilios.*
import ingredientes.*
import recetas.*

object nivelPrueba {

    const cajas = #{}
    const mesas = []

    method iniciar(){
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


        // Crear recetas disponibles durante el nivel
        const receta_1 = new Receta(ingredientes = #{"Pan", "Queso", "Paty"})
        const receta_2 = new Receta(ingredientes = #{"Pan", "Paty"})
        // Agregar recetas disponibles al menu del nivel
        menu.agregarRecetas(receta_1)
        menu.agregarRecetas(receta_2)
        // Agregar spawns de ingredientes
        const cajaPan = new CajaPan(position = game.at(5,14))
        const pilaPlato1 = new CajaPlato(position = game.at(9,17))
        const pilaPlato2 = new CajaPlato(position = game.at(15,17))
        const pilaPlato3 = new CajaPlato(position = game.at(3,4))
        const cajaL = new CajaLechuga(position = game.at(17,7))
        const cajaT = new CajaTomate(position=game.at(17,9))
        const cajaC = new CajaCebolla(position=game.at(17,11))
        const cajaQ = new CajaQueso(position=game.at(17,6))
        // Mostrar cajas
        cajas.add(pilaPlato1)
        cajas.add(pilaPlato2)
        cajas.add(pilaPlato3)
        cajas.add(cajaPan)
        cajas.add(cajaL)
        cajas.add(cajaT)
        cajas.add(cajaC)
        cajas.add(cajaQ)
        const basurero1 = new CestoBasura(position = game.at(14, 14))
        mesas.add(basurero1)
        self.agregarCajas()
        self.mostrarCajas()
        self.agregarMesas()
        game.addVisual(textoEnMano)

        //Tirar a la basura
        
        
       
        
        
        
    }

    method inicializar(){
        config.configurarTeclas()
        game.addVisual(chef1)
    }

    method agregarCajas(){cajas.forEach({caja => caja.agregarse()})}
    method mostrarCajas(){cajas.forEach({caja => game.addVisual(caja)})}
    method agregarMesas(){mesas.forEach({mesa => game.addVisual(mesa) mesa.inicializar()})}
}
