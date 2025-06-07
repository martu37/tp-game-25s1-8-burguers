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
        const receta_2 = new Receta(ingredientes = #{"Pan", "Cebolla", "Queso", "Paty"})
        // Agregar recetas disponibles al menu del nivel
        menu.agregarRecetas(receta_1)
        menu.agregarRecetas(receta_2)
        // Agregar spawns de ingredientes
        const cajaPan = new CajaPan(position = game.at(18,3))
        const cajaPlato = new CajaPlato(position = game.at(18,5))
        const cajaL = new CajaLechuga(position = game.at(18,7))
        const cajaT = new CajaTomate(position=game.at(18,9))
        const cajaC = new CajaCebolla(position=game.at(18,11))
        // Mostrar cajas
        cajas.add(cajaPlato)
        cajas.add(cajaPan)
        cajas.add(cajaL)
        cajas.add(cajaT)
        cajas.add(cajaC)
        self.agregarCajas()
        self.mostrarCajas()
        self.agregarMesas()
    }

    method inicializar(){
        config.configurarTeclas()
        game.addVisual(chef1)
    }

    method agregarCajas(){cajas.forEach({caja => caja.agregarse()})}
    method mostrarCajas(){cajas.forEach({caja => game.addVisual(caja)})}
    method agregarMesas(){mesas.forEach({mesa => game.addVisual(mesa) mesa.inicializar()})}
}
