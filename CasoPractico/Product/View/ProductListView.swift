//
//  ProductListView.swift
//  CasoPractico
//
//  Created by Jessica Vera Perez on 15/10/25.
//

import SwiftUI

struct ProductListView: View {
    var products: [ProductEntity]
    let onSelect: (ProductEntity) -> Void
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 16) {
                    ForEach(Array(products.enumerated()), id: \.offset) { index, product in
                        ProductCard(product: product)
                            .onTapGesture {
                                onSelect(product)
                            }
                    }
                    
                    
                }
                .padding()
            }
            .navigationTitle("Listado de Productos")
        }
    }
}


