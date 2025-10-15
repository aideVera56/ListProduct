//
//  ProductError.swift
//  CasoPractico
//
//  Created by Jessica Vera Perez on 15/10/25.
//

import Foundation

enum GetCartProductsError: Error {
    case generic
    case errorNoData
    case errorURLInvalid
}
