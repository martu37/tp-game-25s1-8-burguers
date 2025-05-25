<<<<<<< HEAD
=======
// Plantilla con metas y tiempo común (?
>>>>>>> rama-bruno
import wollok.game.*
import chef.*
import config.*
import utensilios.*
<<<<<<< HEAD
=======
import ingredientes.*
import recetas.*
>>>>>>> rama-bruno

object nivelPrueba {

    const cajas = #{}

    method iniciar(){
<<<<<<< HEAD
        
        config.configurarTeclas()
        game.addVisual(chef1)
    }

    method inicializar() {
        //Instancicacion islas
        const mesa1 = new Islas(position = game.at(8, 11))
        game.addVisual(mesa1)
        listasGlobales.islas().add(mesa1)

        const tabla1 = new IslasConTabla(position = game.at(5,11))
        game.addVisual(tabla1)
        listasGlobales.islas().add(tabla1)
        listasGlobales.tablasCortar().add(tabla1.posicionTabla())

        const mesa2 = new IslaCostado(position = game.at(4, 9))
        game.addVisual(mesa2)
        listasGlobales.islas().add(mesa2)
        //Fin islas

        //Instancicacion cajas
        const cajaPan = new CajaLechuga(position = game.at(5, 5))
        game.addVisual(cajaPan)
        listasGlobales.cajas().add(cajaPan)
        //Fin Cajas

        listasGlobales.inicializarColisiones()
    }
}
=======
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
        const cajaPan = new CajaPan(position = game.at(2,1))
        const cajaPlato = new CajaPlato(position = game.at(2,2))
        // Mostrar cajas
        cajas.add(cajaPlato)
        cajas.add(cajaPan)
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
>>>>>>> rama-bruno
