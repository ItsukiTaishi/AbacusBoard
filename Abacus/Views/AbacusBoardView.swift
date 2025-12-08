import SwiftUI

// MARK: - 定数定義
struct AbacusConstants {
    // ボード全体
    static let boardWidth: CGFloat = 1300
    static let boardHeight: CGFloat = 350
    static let boardBorderWidth: CGFloat = 20
    static let columnCount: Int = 8
    static let columnSpacing: CGFloat = 50
    
    // 仕切り（梁）
    static let beamWidth: CGFloat = 100
    static let beamHeight: CGFloat = 20
    static let beamInnerWidth: CGFloat = 80
    static let beamInnerHeight: CGFloat = 15
    static let beamOffsetY: CGFloat = -72
    
    // 軸（棒）
    static let rodWidth: CGFloat = 13
    static let rodHeight: CGFloat = 350
    
    // 珠
    static let beadWidth: CGFloat = 80
    static let beadHeight: CGFloat = 40
    
    // 上の珠（5珠）のオフセット
    static let topBeadUpPosition: CGFloat = -25    // 上にある時（カウントしない）
    static let topBeadDownPosition: CGFloat = 8    // 下にある時（5をカウント）
    static let topBeadDragMax: CGFloat = 10        // ドラッグ下限
    
    // 下の珠（1珠）のオフセット
    static let bottomBeadUpPosition: CGFloat = -8  // 上にある時（カウント）
    static let bottomBeadDownPosition: CGFloat = 25 // 下にある時（カウントしない）
    
    // ドラッグ判定の閾値
    static let dragThreshold: CGFloat = 10
    
    // アニメーション
    static let beadAnimationDuration: Double = 0.10
}

struct AbacusBoardView: View {
    @State private var topBeadStates: [Bool] = Array(repeating: false, count: AbacusConstants.columnCount)
    @State private var bottomBeadCounts: [Int] = Array(repeating: 0, count: AbacusConstants.columnCount)
    
    var currentValue: Int {
        var total = 0
        for i in 0..<AbacusConstants.columnCount {
            let place = Int(pow(10.0, Double(AbacusConstants.columnCount - 1 - i)))
            let digit = (topBeadStates[i] ? 5 : 0) + bottomBeadCounts[i]
            total += digit * place
        }
        return total
    }
    
    var body: some View {
        ScrollView(.horizontal) {
            VStack {
                Text("値: \(currentValue)")
                    .font(.title)
                    .padding()
                
                ZStack {
                    // 外枠
                    Rectangle()
                        .strokeBorder(Color.black, lineWidth: AbacusConstants.boardBorderWidth)
                        .frame(width: AbacusConstants.boardWidth, height: AbacusConstants.boardHeight)
                    
                    // 仕切り（梁）
                    Rectangle()
                        .frame(width: AbacusConstants.boardWidth, height: AbacusConstants.beamHeight)
                        .offset(y: AbacusConstants.beamOffsetY)
                    
                    // 珠の列
                    HStack(spacing: AbacusConstants.columnSpacing) {
                        ForEach(0..<AbacusConstants.columnCount, id: \.self) { index in
                            BeadsLineView(
                                isTopBeadDown: $topBeadStates[index],
                                bottomBeadCount: $bottomBeadCounts[index]
                            )
                        }
                    }
                }
                
            }
        }
    }
}

struct BeadsLineView: View {
    @Binding var isTopBeadDown: Bool
    @Binding var bottomBeadCount: Int
    
    @State private var topBeadOffsetY: CGFloat = AbacusConstants.topBeadUpPosition
    @State private var lastOffsetY: CGFloat = AbacusConstants.topBeadUpPosition
    
    private func bottomBeadOffset(index: Int) -> CGFloat {
        let isUp = index < bottomBeadCount
        return isUp ? AbacusConstants.bottomBeadUpPosition : AbacusConstants.bottomBeadDownPosition
    }
    
    var body: some View {
        ZStack {
            // 軸（棒）
            Rectangle()
                .frame(width: AbacusConstants.rodWidth, height: AbacusConstants.rodHeight)
            
            VStack {
                // 上の珠（5珠）
                VStack(spacing:0){
                    BeadHalfShape()
                        .foregroundColor(Color(red: 0.75, green: 0.45, blue: 0.15, opacity: 1.000))
                    BeadBottomHalfShape()
                        .foregroundColor(Color(red: 0.65, green: 0.35, blue: 0.10, opacity: 1.000))
                }
                    .frame(width: AbacusConstants.beadWidth, height: AbacusConstants.beadHeight)
                    .offset(y: topBeadOffsetY)
                    .animation(.easeOut(duration: AbacusConstants.beadAnimationDuration), value: isTopBeadDown)
                    .gesture(
                        DragGesture()
//                            .onChanged { value in
//                                let newOffset = lastOffsetY + value.translation.height
//                                self.topBeadOffsetY = min(max(newOffset, AbacusConstants.topBeadUpPosition), AbacusConstants.topBeadDragMax)
//                            }
                            .onEnded { value in
                                if value.translation.height > AbacusConstants.dragThreshold {
                                    isTopBeadDown = true
                                    topBeadOffsetY = AbacusConstants.topBeadDownPosition
                                    lastOffsetY = AbacusConstants.topBeadDownPosition
                                } else if value.translation.height < -AbacusConstants.dragThreshold {
                                    isTopBeadDown = false
                                    topBeadOffsetY = AbacusConstants.topBeadUpPosition
                                    lastOffsetY = AbacusConstants.topBeadUpPosition
                                } else {
                                    topBeadOffsetY = isTopBeadDown ? AbacusConstants.topBeadDownPosition : AbacusConstants.topBeadUpPosition
                                    lastOffsetY = topBeadOffsetY
                                }
                            }
                    )
                
                // 仕切り
                ZStack {
                    Rectangle()
                        .frame(width: AbacusConstants.beamWidth, height: AbacusConstants.beamHeight)
                    Rectangle()
                        .frame(width: AbacusConstants.beamInnerWidth, height: AbacusConstants.beamInnerHeight)
                        .foregroundStyle(Color.white)
                }
                
                // 下の珠（1珠 x 4）
                ForEach(0..<4, id: \.self) { index in
                    VStack(spacing:0){
                        BeadHalfShape()
                            .foregroundColor(Color(red: 0.75, green: 0.45, blue: 0.15, opacity: 1.000))
                        BeadBottomHalfShape()
                            .foregroundColor(Color(red: 0.65, green: 0.35, blue: 0.10, opacity: 1.000))
                    }
                        .frame(width: AbacusConstants.beadWidth, height: AbacusConstants.beadHeight)
                        .offset(y: bottomBeadOffset(index: index))
                        .animation(.easeOut(duration: AbacusConstants.beadAnimationDuration), value: bottomBeadCount)
                        .gesture(
                            DragGesture()
                                .onEnded { value in
                                    if value.translation.height < -AbacusConstants.dragThreshold {
                                        bottomBeadCount = max(bottomBeadCount, index + 1)
                                    } else if value.translation.height > AbacusConstants.dragThreshold {
                                        bottomBeadCount = min(bottomBeadCount, index)
                                    }
                                }
                        )
                }
            }
        }
    }
}

struct BeadShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let w = rect.width
        let h = rect.height
        
        path.move(to: CGPoint(x: w * 0.375, y: 0))
        path.addLine(to: CGPoint(x: w * 0.625, y: 0))
        path.addLine(to: CGPoint(x: w, y: h * 0.5))
        path.addLine(to: CGPoint(x: w * 0.625, y: h))
        path.addLine(to: CGPoint(x: w * 0.375, y: h))
        path.addLine(to: CGPoint(x: 0, y: h * 0.5))
        path.closeSubpath()
        
        return path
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
   AbacusBoardView()
}
