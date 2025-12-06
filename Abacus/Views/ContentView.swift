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
        ZStack {
            Rectangle()
                .strokeBorder(Color.black, lineWidth: 20)
                .frame(width: 1300, height: 500)
        }
        
    }
}



#Preview {
    ContentView()
}
