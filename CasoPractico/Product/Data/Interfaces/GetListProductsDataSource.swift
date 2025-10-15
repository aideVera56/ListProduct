//
//  GetListProductsDataSource.swift
//  CasoPractico
//
//  Created by Jessica Vera Perez on 15/10/25.
//

import Foundation

protocol GetListProductsDataSource {
    func gatProductList() async -> Response<ProductModelDTO, GetCartProductsError>
}
