// Plantilla con metas y tiempo común (?
import wollok.game.*
import chef.*
import config.*
import utensilios.*
import ingredientes.*
import recetas.*

object nivelPrueba {

    const cajas = #{}

    method iniciar(){
        /*
        const mesa1 = new Islas(position = game.at(8,11))
        game.addVisual(mesa1)
        listasGlobales.islas().add(mesa1)
        const tabla1 = new IslasConTabla(position = game.at(5,11))
        listasGlobales.islas().add(tabla1)
        */
        // Fin islas 

        // Crear recetas disponibles durante el nivel
        const receta_1 = new Receta(ingredientes = #{"Pan", "Queso", "Paty"})
        const receta_2 = new Receta(ingredientes = #{"Pan", "Cebolla", "Queso", "Paty"})
        // Agregar recetas disponibles al menu del nivel
        menu.agregarRecetas(receta_1)
        menu.agregarRecetas(receta_2)
        // Agregar spawns de ingredientes
        const cajaPan = new CajaPan(position = game.at(5,11))
        const cajaPlato = new CajaPlato(position = game.at(5,9))
        const cajaQueso = new CajaQueso(position = game.at(5,10))
        const cajaLechuga = new CajaLechuga(position = game.at(5,12))

        // Mostrar cajas
        cajas.add(cajaPlato)
        cajas.add(cajaPan)
        cajas.add(cajaQueso)
        cajas.add(cajaLechuga)
        self.agregarCajas()
        self.mostrarCajas()
    }

    method inicializar(){
        config.configurarTeclas()
        game.addVisual(chef1)
    }

    method agregarCajas(){cajas.forEach({caja => caja.agregarse()})}
    method mostrarCajas(){cajas.forEach({caja => game.addVisual(caja)})}
}
