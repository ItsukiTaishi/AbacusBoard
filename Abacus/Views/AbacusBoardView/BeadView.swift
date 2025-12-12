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
                .foregroundColor(Color(red: 0.75, green: 0.45, blue: 0.15, opacity: 1.000))
            BeadBottomHalfShape()
                .foregroundColor(Color(red: 0.65, green: 0.35, blue: 0.10, opacity: 1.000))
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
