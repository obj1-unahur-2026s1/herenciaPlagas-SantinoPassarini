import plagas.*

class Hogar {
    
    var mugre // varía de hogar en hogar. Pero es variable porque al recibir ataque hay que cambiar

    const confort // varía de hogar en hogar

    method esBueno() = mugre * 2 <= confort

    method recibirAtaqueDe(unaPlaga) {
        mugre = mugre + unaPlaga.nivelDeDaño()
    }
}

class Huerta {
    
    var produccion

    method esBueno() = produccion > nivelDeCosechas.valor() // esto no me cierra como objeto. Por que no es un atributo simple de la clase?
    // La explicacion del profe es que todas las huertas usan el mismo objeto
    // y a su vez el valor puede cambiar. Por eso el objeto nivelDeCOsecha

    method recibirAtaqueDe(unaPlaga) {
        produccion = produccion - (unaPlaga.nivelDeDaño() * 0.1 +
        if(unaPlaga.transimeEnfermedad()) 10 else 0) // ejemplo de buen uso del if, segun el profe
    }
}

object nivelDeCosechas {
    var property valor = 10
}

class Mascota {
    
    var salud

    method esBueno() = salud > 250

    method recibirAtaqueDe(unaPlaga) {
        if(unaPlaga.transimeEnfermedad()) {
            salud = (salud - unaPlaga.nivelDeDaño()).max(0)
        }
    }
}

class Barrio {
    
    const property elementos = [] // Guarda 'elementos' porque tiene que ser una estructura polimorfica.

    method esCopado() {
        return
        self.cantElementosBuenos() > elementos.size() / 2
    }

    method cantElementosBuenos() {
        return elementos.count({e => e.esBueno()})
    }
    
    method esBueno()
}