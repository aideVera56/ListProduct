//
//  GetListProductsUseCaseImp.swift
//  CasoPractico
//
//  Created by Jessica Vera Perez on 15/10/25.
//

import Foundation

class GetListProductsUseCaseImp: GetListProductsUseCase {
    let repository: GetListProductsRepository
    
    init(repository: GetListProductsRepository) {
        self.repository = repository
    }
    
    func getProductList() async -> Response<[ProductEntity], GetCartProductsError> {
        let result = await repository.gatProducts()
        
        guard let response = try? result.get() else {
            guard case .failure(let failure) = result else {
                return .failure(.generic)
            }
            return .failure(failure)
        }
        return .success(response)
    }
}
