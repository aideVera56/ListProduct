//
//  GetListProductsInfraestructure.swift
//  CasoPractico
//
//  Created by Jessica Vera Perez on 15/10/25.
//

import Foundation

protocol GetListProductsInfraestructure {
    func getProductList() async -> Response<ProductModelDTO, GetCartProductsError>
}
