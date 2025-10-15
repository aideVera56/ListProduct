//
//  GetListProductsInfraestructureImp.swift
//  CasoPractico
//
//  Created by Jessica Vera Perez on 15/10/25.
//

import Foundation

class GetListProductsInfraestructureImp: GetListProductsInfraestructure {
    func getProductList() async -> Result<ProductModelDTO, GetCartProductsError> {
        guard let url = URL(string: "http://alb-dev-ekt-875108740.us-east-1.elb.amazonaws.com/apps/moviles/caso-practico/plp") else {
            return .failure(.errorURLInvalid)
        }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let products = try JSONDecoder().decode(ProductModelDTO.self, from: data)
            return .success(products)
        } catch {
            return .failure(.errorNoData)
        }
    }
}
