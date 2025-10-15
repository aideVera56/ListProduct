//
//  ProductCard.swift
//  CasoPractico
//
//  Created by Jessica Vera Perez on 15/10/25.
//

import SwiftUI

struct ProductCard: View {
    let product: ProductEntity

    var body: some View {
        HStack(spacing: 16) {
            if let url = URL(string: product.getUrlImagene()) {
                AsyncImage(url: url) { image in
                    image
                        .resizable()
                        .scaledToFit()
                        .frame(width: 150, height: 150)
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                } placeholder: {
                    ProgressView()
                        .frame(width: 150, height: 150)
                }
            } else {
                Image(systemName: "photo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 150, height: 150)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .foregroundColor(.gray)
            }


            VStack(alignment: .leading, spacing: 6) {
                Text(product.getNombre())
                    .font(.headline)
                Text("Categoría: \(product.getcodigoCategoria())")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                Text("$ \(product.getPrecio())")
                    .font(.title3)
                    .bold()
            }

            Spacer()
        }
        .padding()
        .background(Color(.systemGray6))
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .shadow(radius: 2)
    }
}



