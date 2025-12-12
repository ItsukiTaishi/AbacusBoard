//
//  ContentView.swift
//  Abacus
//
//  Created by 山田大陽 on 2025/12/04.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    var body: some View {
        TitleView()
    }
}



#Preview {
   ContentView()
        .environment(AbacusViewModel())
        
}
