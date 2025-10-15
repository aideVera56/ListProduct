//
//  CasoPracticoApp.swift
//  CasoPractico
//
//  Created by Jessica Vera Perez on 15/10/25.
//

import SwiftUI

@main
struct CasoPracticoApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView(productViewModel: ProductViewModel(products: []))
        }
    }
}
