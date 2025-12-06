

import SwiftUI
import SwiftData

struct AbacusBoardView: View {

    var body: some View {
        ScrollView(.horizontal) {
            ZStack {
                Rectangle()
                    .strokeBorder(Color.black, lineWidth: 20)
                    .frame(width: 1300, height: 400)
                Rectangle()
                    .frame(width: 1300, height: 20)
                    .offset(x: 0, y: -72)
                HStack(spacing:50){
                    ForEach(1..<9) { num in
                        BeadsLineView()
                    }
                }
                
                
                
            }
        }
        
    }
}

struct BeadsLineView: View {
    @State private var offsetY: CGFloat = 0
        @State private var lastOffsetY: CGFloat = 0
    
    var body: some View {
        ZStack{
            Rectangle()
                .frame(width: 13, height: 400)
            VStack{
                BeadShape()
                    .foregroundStyle(Color.brown)
                    .frame(width: 80, height: 40)
                    .offset(y:offsetY)
                    .gesture(
                        DragGesture()
                            .onChanged { value in
                                // 現在のオフセット + ドラッグ量
                                let newOffset = lastOffsetY + value.translation.height
                            
                                if newOffset < -50 {
                                    self.offsetY = -50
                                } else if newOffset > 10 {
                                    self.offsetY = 10
                                } else {
                                    self.offsetY = newOffset
                                }
                            }
                            .onEnded { value in
                                // ドラッグ終了時に位置を保存
                                self.lastOffsetY = self.offsetY
                            }
                    )
                ZStack{
                    Rectangle()
                        .frame(width: 100, height: 20)
                    Rectangle()
                        .frame(width: 80, height: 15)
                        .foregroundStyle(Color.white)
                        
                }
                
                ForEach(1..<5){ num in
                    BeadShape()
                        .foregroundStyle(Color.brown)
                        .frame(width: 80, height: 40)
                }
            }
        }
    }
}

struct BeadShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        
        // フレームの幅と高さ
        let w = rect.width
        let h = rect.height
        
        
        // 左上 (幅の25%, 上端)
        path.move(to: CGPoint(x: w * 0.375, y: 0))
        
        // 右上 (幅の75%, 上端)
        path.addLine(to: CGPoint(x: w * 0.625, y: 0))
        
        // 右端 (幅の100%, 高さの半分)
        path.addLine(to: CGPoint(x: w, y: h * 0.5))
        
        // 右下 (幅の75%, 下端)
        path.addLine(to: CGPoint(x: w * 0.625, y: h))
        
        // 左下 (幅の25%, 下端)
        path.addLine(to: CGPoint(x: w * 0.375, y: h))
        
        // 左端 (幅の0%, 高さの半分)
        path.addLine(to: CGPoint(x: 0, y: h * 0.5))
        
        path.closeSubpath()
        
        return path
    }
}

#Preview {
    AbacusBoardView()
}
