//
//  GetListProductsReposotoryImp.swift
//  CasoPractico
//
//  Created by Jessica Vera Perez on 15/10/25.
//

import Foundation

class GetListProductsReposotoryImp: GetListProductsRepository {
    let dataSource: GetListProductsDataSource
    
    init(dataSource: GetListProductsDataSource) {
        self.dataSource = dataSource
    }
    
    func gatProducts() async -> Result<[ProductEntity], GetCartProductsError> {
        let result = await dataSource.gatProductList()
        
        guard let response = try? result.get() else {
            guard case .failure(let failure) = result else {
                return .failure(.generic)
            }
            return .failure(failure)
        }
        
        guard let data = try? GetListProductsMapper.mapper(products: response.resultado?.productos) else {
            return .failure(.generic)
        }
        
        
        return .success(data)
    }
}
