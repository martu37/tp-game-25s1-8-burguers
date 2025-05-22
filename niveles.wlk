// Plantilla con metas y tiempo común (?
import pruebas.*
import wollok.game.*
import chef.*
import config.*
import utensilios.*
import ingredientes.*
import recetas.*

object nivelPrueba {

    const cajas = #{}

    method iniciar(){
        config.configurarTeclas()
        game.addVisual(isla)
        game.addVisual(tablaCortar)
        game.addVisual(chef1)
        game.addVisual(tomate)
        posicionesMuebles.inicializar()
        // Crear recetas disponibles durante el nivel
        const receta_1 = new Receta(ingredientes = #{"Pan", "Queso", "Paty"})
        const receta_2 = new Receta(ingredientes = #{"Pan", "Cebolla", "Queso", "Paty"})
        // Agregar recetas disponibles al menu del nivel
        menu.agregarRecetas(receta_1)
        menu.agregarRecetas(receta_2)
        // Agregar spawns de ingredientes
        const CajaPan = new cajaPan(position = game.at(2,8))
        const CajaQueso = new cajaQueso(position = game.at(2,6))
        // Mostrar cajas
        cajas.add(CajaPan)
        cajas.add(CajaQueso)
        self.mostrarCajas()
    }

    method mostrarCajas(){cajas.forEach({caja => game.addVisual(caja)})}
}
