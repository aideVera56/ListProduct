//
//  ProductViewModel.swift
//  CasoPractico
//
//  Created by Jessica Vera Perez on 15/10/25.
//

import SwiftUI
import Combine

class ProductViewModel: ObservableObject {
    @Published var products: [ProductEntity] = []
    
    init(products: [ProductEntity]) {
        self.products = products
    }
    
    func getProducts() {
        Task {
            let useCase = GetListProductsFactory.build()
            let response = await useCase.getProductList()
            
            await MainActor.run {
                switch response {
                case .success(let products):
                    self.products = products
                case .failure(let error):
                    print(error)
                }
            }
        }
    }
    
}
