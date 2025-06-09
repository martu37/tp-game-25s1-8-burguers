// Plantilla con metas y tiempo común (?
import wollok.game.*
import chef.*
import config.*
import utensilios.*
import ingredientes.*
import recetas.*

object nivelPrueba {

    const cajas = #{}
    const islas = #{}

    method iniciar(){
        
        const mesa1 = new Islas(position = game.at(8,11))
        
        const tabla1 = new IslasConTabla(position = game.at(5,11))
        
        // Fin islas 
        
        // Agregar spawns de ingredientes
        const cajaPan = new CajaPan(position = game.at(2,1))
        const cajaPlato = new CajaPlato(position = game.at(2,2))
        
        // Mostrar cajas e islas
        islas.add(mesa1)
        islas.add(tabla1)
        cajas.add(cajaPlato)
        cajas.add(cajaPan)
        self.agregarCajas()
        self.agregarIslas()
        self.mostrarCajas()
        self.mostrarIslas()
        self.inicializarIslas()
    }

    method inicializar(){
        config.configurarTeclas()
        game.addVisual(chef1)
    }

    method agregarCajas(){cajas.forEach({caja => caja.agregarse()})}
    method mostrarCajas(){cajas.forEach({caja => game.addVisual(caja)})}
    method inicializarIslas(){islas.forEach({isla => isla.inicializar()})}
    method agregarIslas(){islas.forEach({isla => isla.agregarse()})}
    method mostrarIslas(){islas.forEach({isla => game.addVisual(isla)})}
}
