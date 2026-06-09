import elementos.*

class Plaga {
    
    var poblacion

    // yo lo haría abstracto
    method nivelDeDaño()

    method transimeEnfermedad() {
        return poblacion >= 10 &&
        self.condicionAdicional()
    }

    method condicionAdicional()

    method atacar(unElemento) {
        unElemento.recibirAtaqueDe(self)
        poblacion = poblacion * 1.1
        // El profe nos mostró otra forma de hacerlo sin metodos abstractos
    }
}

class Cucarachas inherits Plaga {
    
    var pesoPromedio

    override method nivelDeDaño() {
        return poblacion * 0.5
    }

    override method condicionAdicional() {
        return pesoPromedio >= 10
    }

    override method atacar(unElemento) {
        super(unElemento)
        pesoPromedio += 2
    }
}

class Pulgas inherits Plaga {
    
    override method nivelDeDaño() = poblacion * 2
    
    override method condicionAdicional() = true
}

class Garrapatas inherits Pulgas {
    override method atacar(unElemento) {
        unElemento.recibirAtaqueDe(self)
        poblacion = poblacion * 1.2
    }
}

class Mosquitos inherits Plaga {
    
    override method nivelDeDaño() = poblacion

    override method condicionAdicional() = poblacion % 3 == 0
}