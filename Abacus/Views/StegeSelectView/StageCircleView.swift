//
//  StageCircleView.swift
//  Abacus
//
//  Created by student on 2025/12/12.
//

import SwiftUI

struct StageCircleView: View {
    var CircleActive: Bool = false
    
    var body: some View {
        
        Circle()
            .fill(Color.white)
            .frame(width: 100, height: 100)
            .shadow(radius: 3, x:12, y:12)
            .overlay{
               Circle()
                    .fill(CircleActive ? Color(hex: "#ff0000") : Color(hex: "#505050"))
                    .frame(width: 80, height: 80)
            }
    }
}




#Preview {
    StageCircleView()
}
