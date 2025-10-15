//
//  GetListProductsMapper.swift
//  CasoPractico
//
//  Created by Jessica Vera Perez on 15/10/25.
//

import Foundation

class GetListProductsMapper {
    static func mapper(products: [ProductoDTO]?) -> [ProductEntity] {
        guard let dtoProducts = products else { return [] }
        let entityProducts: [ProductEntity] = setDataToEntityOf(dto: dtoProducts)
        return entityProducts
    }
    
    static func setDataToEntityOf(dto: [ProductoDTO]) -> [ProductEntity] {
        let productos = dto.map{ producto in
            return ProductEntity(id: producto.id ?? "",
                                 idLinea: producto.idLinea ?? 0,
                                 codigoCategoria: producto.codigoCategoria ?? "",
                                 idModalidad: producto.idModalidad ?? 0,
                                 relevancia: producto.relevancia ?? 0,
                                 lineaCredito: producto.lineaCredito ?? "",
                                 pagoSemanalPrincipal: producto.pagoSemanalPrincipal ?? 0,
                                 plazoPrincipal: producto.plazoPrincipal ?? 0,
                                 disponibleCredito: producto.disponibleCredito ?? false,
                                 abonosSemanales: setDataToEntityOf(dtoWeek: producto.abonosSemanales ?? []),
                                 sku: producto.sku ?? "",
                                 nombre: producto.nombre ?? "",
                                 urlImagenes: setDataToEntityOf(dtoUrlImages: producto.urlImagenes ?? []),
                                 precioRegular: producto.precioRegular ?? 0,
                                 precioFinal: producto.precioFinal ?? 0,
                                 porcentajeDescuento: producto.porcentajeDescuento ?? 0,
                                 descuento: producto.descuento ?? false,
                                 precioCredito: producto.precioCredito ?? 0,
                                 montoDescuento: producto.montoDescuento ?? 0)
        }
        
        return productos
    }
    
    private static func setDataToEntityOf(dtoWeek: [AbonosSemanalDTO]?) -> [AbonosSemanal] {
        guard let dtoWeek = dtoWeek else { return [] }
        
        let abonosSemanales: [AbonosSemanal] = dtoWeek.map{ abono in
            return AbonosSemanal(plazo: abono.plazo ?? 0,
                                 montoAbono: abono.montoAbono ?? 0,
                                 montoDescuentoAbono: abono.montoDescuentoAbono ?? 0,
                                 montoUltimoAbono: abono.montoUltimoAbono ?? 0,
                                 montoFinalCredito: abono.montoFinalCredito ?? 0,
                                 idPromocion: abono.idPromocion ?? 0,
                                 montoDescuentoElektra: abono.montoDescuentoElektra ?? 0,
                                 montoDescuentoBanco: abono.montoDescuentoBanco ?? 0,
                                 precio: abono.precio ?? 0,
                                 montoAbonoDigital: abono.montoAbonoDigital ?? 0)
        }
        
        return abonosSemanales
        
    }
    
    private static func setDataToEntityOf(dtoUrlImages: [String]?) -> [String] {
        guard let dtoUrlImages = dtoUrlImages else { return [] }
        
        let urlImages: [String] = dtoUrlImages
        return urlImages
    }
}
