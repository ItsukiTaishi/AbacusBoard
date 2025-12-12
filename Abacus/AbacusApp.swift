//
//  AbacusApp.swift
//  Abacus
//
//  Created by 山田大陽 on 2025/12/04.
//

import SwiftUI

@main
struct AbacusApp: App {
    @State private var viewModel = AbacusViewModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(viewModel)
                
        }
    }
}
