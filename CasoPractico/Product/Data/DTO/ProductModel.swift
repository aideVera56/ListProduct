//
//  ProductModel.swift
//  CasoPractico
//
//  Created by Jessica Vera Perez on 15/10/25.
//

import Foundation

// MARK: - DTO
struct ProductModelDTO: Codable {
    let mensaje, advertencia: String?
    let resultado: ResultDTO?
}

// MARK: - Resultado
struct ResultDTO: Codable {
    let paginacion: PaginacionDTO?
    let categoria: String?
    let productos: [ProductoDTO]?
}

// MARK: - Paginacion
struct PaginacionDTO: Codable {
    let pagina, totalPaginas, totalRegistros, totalRegistrosPorPagina: Int?
}

// MARK: - Producto
struct ProductoDTO: Codable {
    let id: String?
    let idLinea: Int?
    let codigoCategoria: String?
    let idModalidad, relevancia: Int?
    let lineaCredito: String?
    let pagoSemanalPrincipal, plazoPrincipal: Int?
    let disponibleCredito: Bool?
    let abonosSemanales: [AbonosSemanalDTO]?
    let sku, nombre: String?
    let urlImagenes: [String]?
    let precioRegular: Int?
    let precioFinal, porcentajeDescuento: Double?
    let descuento: Bool?
    let precioCredito, montoDescuento: Double?
}

// MARK: - AbonosSemanale
struct AbonosSemanalDTO: Codable {
    let plazo, montoAbono, montoDescuentoAbono, montoUltimoAbono: Int?
    let montoFinalCredito, idPromocion, montoDescuentoElektra, montoDescuentoBanco: Int?
    let precio, montoAbonoDigital: Int?
}

