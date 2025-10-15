//
//  GetListProductsUseCase.swift
//  CasoPractico
//
//  Created by Jessica Vera Perez on 15/10/25.
//

import Foundation

protocol GetListProductsUseCase {
    func getProductList() async -> Response<[ProductEntity], GetCartProductsError>
}
