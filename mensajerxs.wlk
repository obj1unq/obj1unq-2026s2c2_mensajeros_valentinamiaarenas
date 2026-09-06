object jeanGray {
    const peso = 65
    
    method puedeLlamar() {
        return true
    }

    method peso() {
        return peso
    }

}

object neo {
    const peso = 0
    var credito = 1

    method peso() {
        return peso
    }

    method puedeLlamar() {
        return credito > 0
    }

    method credito(_credito) {
        credito = _credito
    }

}

object saraConnor {
    var pesoPropio = 0
    var vehiculo = camion

    method pesoPropio(_pesoPropio) {
        pesoPropio = _pesoPropio
    }

    method peso() {
        return pesoPropio + vehiculo.peso()
    }

    method vehiculo(_vehiculo) {
        vehiculo = _vehiculo
    }

    method puedeLlamar() {
        return false
    }
}

object camion {
    const peso = 500
    var acopladores = 0

    method peso() {
        return peso + acopladores * 500
    }

    method acopladores(_acopladores) {
        acopladores = _acopladores 
    }

}

object moto {
    const peso = 100

    method peso() {
        return peso
    }
}

object puenteBrooklyn {
    method puedePasar(mensajerx) {
        return mensajerx.peso() <= 1000
    }

    method precio() {
        return 150
    }
}

object laMatrix {
    method puedePasar(mensajerx) {
        return mensajerx.puedeLlamar()
    }

    method precio() {
        return 500
    }
}

object paquete {
    var estaPagado = 0
    var destinoEntrega = laMatrix

    method precio(destino) {
        return destino.precio()
    }

    method estaPagado() {
        return estaPagado == destinoEntrega.precio() 
    }

    method pagarPaquete() {
        estaPagado = destinoEntrega.precio()
    }

    method destinoEntrega(_destinoEntrega) {
        destinoEntrega = _destinoEntrega
    }

    method puedeSerEntregadoPor(mensajerx) {
        return destinoEntrega.puedePasar(mensajerx) && self.estaPagado()
    }

}

