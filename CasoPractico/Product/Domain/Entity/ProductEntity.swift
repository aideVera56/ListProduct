//
//  ProductEntity.swift
//  CasoPractico
//
//  Created by Jessica Vera Perez on 15/10/25.
//

import Foundation

struct ProductEntity {
    private let id: String
    private let idLinea: Int
    private let codigoCategoria: String
    private let idModalidad, relevancia: Int
    private let lineaCredito: String
    private let pagoSemanalPrincipal, plazoPrincipal: Int
    private let disponibleCredito: Bool
    private let abonosSemanales: [AbonosSemanal]
    private let sku, nombre: String
    private let urlImagenes: [String]
    private let precioRegular: Int
    private let precioFinal, porcentajeDescuento: Double
    private let descuento: Bool
    private let precioCredito, montoDescuento: Double
    
    init(id: String, idLinea: Int, codigoCategoria: String, idModalidad: Int, relevancia: Int, lineaCredito: String, pagoSemanalPrincipal: Int, plazoPrincipal: Int, disponibleCredito: Bool, abonosSemanales: [AbonosSemanal], sku: String, nombre: String, urlImagenes: [String], precioRegular: Int, precioFinal: Double, porcentajeDescuento: Double, descuento: Bool, precioCredito: Double, montoDescuento: Double) {
        self.id = id
        self.idLinea = idLinea
        self.codigoCategoria = codigoCategoria
        self.idModalidad = idModalidad
        self.relevancia = relevancia
        self.lineaCredito = lineaCredito
        self.pagoSemanalPrincipal = pagoSemanalPrincipal
        self.plazoPrincipal = plazoPrincipal
        self.disponibleCredito = disponibleCredito
        self.abonosSemanales = abonosSemanales
        self.sku = sku
        self.nombre = nombre
        self.urlImagenes = urlImagenes
        self.precioRegular = precioRegular
        self.precioFinal = precioFinal
        self.porcentajeDescuento = porcentajeDescuento
        self.descuento = descuento
        self.precioCredito = precioCredito
        self.montoDescuento = montoDescuento
    }
    
    // MARK: - Funciones para pintar vista
    func getNombre() -> String {
        return nombre
    }
    
    func getcodigoCategoria() -> String {
        return codigoCategoria
    }
    
    func getPrecio() -> String {
        let precio = abonosSemanales.first?.getPrecio() ?? 0
        return String(precio)
    }
    
    func getUrlImagene() -> String {
        return urlImagenes.first ?? ""
    }
    
}

// MARK: - AbonosSemanale
struct AbonosSemanal {
    private let plazo, montoAbono, montoDescuentoAbono, montoUltimoAbono: Int
    private let montoFinalCredito, idPromocion, montoDescuentoElektra, montoDescuentoBanco: Int
    private let precio, montoAbonoDigital: Int
    
    init(plazo: Int, montoAbono: Int, montoDescuentoAbono: Int, montoUltimoAbono: Int, montoFinalCredito: Int, idPromocion: Int, montoDescuentoElektra: Int, montoDescuentoBanco: Int, precio: Int, montoAbonoDigital: Int) {
        self.plazo = plazo
        self.montoAbono = montoAbono
        self.montoDescuentoAbono = montoDescuentoAbono
        self.montoUltimoAbono = montoUltimoAbono
        self.montoFinalCredito = montoFinalCredito
        self.idPromocion = idPromocion
        self.montoDescuentoElektra = montoDescuentoElektra
        self.montoDescuentoBanco = montoDescuentoBanco
        self.precio = precio
        self.montoAbonoDigital = montoAbonoDigital
    }
    
    func getPrecio() -> Int {
        return precio
    }
}

typealias Response = Swift.Result
