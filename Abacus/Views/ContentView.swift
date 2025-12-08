//
//  ContentView.swift
//  Abacus
//
//  Created by 山田大陽 on 2025/12/04.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var items: [Item]

    var body: some View {
        VStack{
            Spacer()
            AbacusBoardView()
        }
        
        
    }
}



#Preview {
    ContentView()
}
