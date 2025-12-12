//
//  StageCircleView.swift
//  Abacus
//
//  Created by student on 2025/12/12.
//

import SwiftUI

struct StageCircleView: View {
    var body: some View {
        
        Circle()
            .fill(Color.black)
            .frame(width: 100, height: 100)
            .shadow(radius: 10, x:12, y:12)
    }
}

#Preview {
    StageCircleView()
}
