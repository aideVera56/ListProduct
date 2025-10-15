//
//  GetListProductsDataSourceImp.swift
//  CasoPractico
//
//  Created by Jessica Vera Perez on 15/10/25.
//

import Foundation

class GetListProductsDataSourceImp: GetListProductsDataSource {
    let api: GetListProductsInfraestructure
    
    init(api: GetListProductsInfraestructure) {
        self.api = api
    }
    
    func gatProductList() async -> Result<ProductModelDTO, GetCartProductsError> {
        let response = await api.getProductList()
        
        guard let data = try? response.get() else {
            guard case .failure(let error) = response else {
                return .failure(.generic)
            }
            return .failure(error)
        }
        return .success(data)
    }
}
