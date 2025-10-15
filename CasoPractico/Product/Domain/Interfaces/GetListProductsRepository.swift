//
//  GetListProductsRepository.swift
//  CasoPractico
//
//  Created by Jessica Vera Perez on 15/10/25.
//

import Foundation

protocol GetListProductsRepository {
    func gatProducts() async -> Response<[ProductEntity], GetCartProductsError>
}
