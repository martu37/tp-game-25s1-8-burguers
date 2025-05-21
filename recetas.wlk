
class Receta {
    const property ingredientes = #{}
}

object menu{
    const property recetasDisponibles = #{}
    method agregarRecetas(receta){recetasDisponibles.add(receta)}
}

object plato {
    const property ingredientes = #{}

    method agregarIngrediente(ingrediente){ingredientes.add(ingrediente)}
    
    // Verificar si en el menu hay alguna receta igual a la del plato
    method verificarReceta(){ 
        return menu.recetasDisponibles().any({receta => receta.ingredientes() == self.ingredientes()})
    }
}


