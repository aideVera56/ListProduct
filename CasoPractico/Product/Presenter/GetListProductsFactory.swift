//
//  GetListProductsFactory.swift
//  CasoPractico
//
//  Created by Jessica Vera Perez on 15/10/25.
//

import Foundation

struct GetListProductsFactory {
    static func getApi() -> GetListProductsInfraestructure {
        return GetListProductsInfraestructureImp()
    }
    
    static func getDataSource() -> GetListProductsDataSource {
        return GetListProductsDataSourceImp(api: getApi())
    }
    
    static func getRepository() -> GetListProductsRepository {
        return GetListProductsReposotoryImp(dataSource: getDataSource())
    }
    
    static func build() -> GetListProductsUseCase {
        return GetListProductsUseCaseImp(repository: getRepository())
    }
}
