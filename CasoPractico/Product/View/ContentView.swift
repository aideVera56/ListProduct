//
//  ContentView.swift
//  CasoPractico
//
//  Created by Jessica Vera Perez on 15/10/25.
//

import SwiftUI

struct ContentView: View {
    
    @State private var selectedProduct: ProductEntity?
    @State private var showingProductList = false
    @StateObject var productViewModel: ProductViewModel
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                if let product = selectedProduct {
                    VStack(spacing: 10) {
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

                        Text(product.getNombre())
                            .font(.title2)
                            .bold()

                        Text("Precio: $\(product.getPrecio())")
                            .font(.headline)
                        Text("Categoría: \(product.getcodigoCategoria())")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                } else {
                    Text("No hay producto seleccionado")
                        .foregroundColor(.gray)
                }

                Button("Ver Productos") {
                    productViewModel.getProducts()
                    showingProductList = true
                    
                }
                .buttonStyle(.borderedProminent)
                .sheet(isPresented: $showingProductList) {
                    ProductListView(products: productViewModel.products) { product in
                        selectedProduct = product
                        showingProductList = false
                    }
                }
            }
            .padding()
            .navigationTitle("Productos")
            .onAppear(){
                
            }
        }
    }
}



