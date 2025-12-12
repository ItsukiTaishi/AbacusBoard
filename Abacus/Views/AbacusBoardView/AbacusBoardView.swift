import SwiftUI

// MARK: - 定数定義
struct AbacusConstants {
    // ボード全体
    static let boardWidth: CGFloat = 1300
    static let boardHeight: CGFloat = 350
    static let boardBorderWidth: CGFloat = 20
    static let columnCount: Int = 12
    static let columnSpacing: CGFloat = 0
    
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
    @Environment(AbacusViewModel.self) var viewModel
    
    var body: some View {
        
            VStack {
                    Text("値: \(String(format: "%.1f", viewModel.currentValue))")
                        .font(.title)
                        .padding()
                Button{
                    viewModel.reset()
                }label: {
                    Text("願いましては")
                        .font(Font.largeTitle.bold())
                }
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
                            BeadsLineView(columnIndex:index)
                        }
                    }
                }
                
            }
        
    }
}






#Preview {
   AbacusBoardView()
        .environment(AbacusViewModel())
}
