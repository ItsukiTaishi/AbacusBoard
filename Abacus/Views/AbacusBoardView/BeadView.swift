//
//  BeadView.swift
//  Abacus
//
//  Created by hasegawa on 2025/12/08.
//

import SwiftUI

struct BeadView: View {
    var body: some View {
        VStack(spacing:0){
            BeadHalfShape()
                .foregroundColor(Color(hex: "#BF7326"))
            BeadBottomHalfShape()
                .foregroundColor(Color(hex: "#A6591A"))
        }
    }
 
}

struct BeadHalfShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let w = rect.width
        let h = rect.height
        
        path.move(to: CGPoint(x: w * 0.375, y: 0))
        path.addLine(to: CGPoint(x: w * 0.625, y: 0))
        path.addLine(to: CGPoint(x: w, y: h))
        path.addLine(to: CGPoint(x: 0, y: h))
        path.closeSubpath()
        
        return path
    }
}

struct BeadBottomHalfShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let w = rect.width
        let h = rect.height

        path.move(to: CGPoint(x: w, y: 0))
        path.addLine(to: CGPoint(x: w * 0.625, y: h))
        path.addLine(to: CGPoint(x: w * 0.375, y: h))
        path.addLine(to: CGPoint(x: 0, y: 0))
        path.closeSubpath()
        
        return path
    }
}

#Preview {
    BeadView()
}
