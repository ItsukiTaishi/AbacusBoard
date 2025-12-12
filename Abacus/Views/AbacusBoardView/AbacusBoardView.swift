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
                
                ZStack {
                    
                    Button {
                        viewModel.reset()
                    } label: {
                        Rectangle()
                            .frame(width: 70
                                   , height: 50)
                            .foregroundStyle(
                                        LinearGradient(
                                            colors: [
                                                // ハイライト：鈍い光沢（暗めのグレー）
                                                Color(red: 0.45, green: 0.45, blue: 0.50),
                                                // シャドウ：限りなく黒に近い銀（ガンメタル）
                                                Color(red: 0.15, green: 0.15, blue: 0.20),
                                                // 反射光：少しだけ明るさを戻す
                                                Color(red: 0.30, green: 0.30, blue: 0.35)
                                            ],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                            .clipShape(.rect( topLeadingRadius: 20,
                                              topTrailingRadius: 20

                            ))
                    }
                    .buttonStyle(DentingButtonStyle())
                    .offset(x: -450, y: -200)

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


// 押すと沈み込む（凹む）動きを定義するボタンスタイル
struct DentingButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            // 押された時はY方向に+15ずらす
            .offset(y: configuration.isPressed ? 15 : 0)
            .animation(.linear(duration: 0.05), value: configuration.isPressed)
    }
}



#Preview {
   AbacusBoardView()
        .environment(AbacusViewModel())
}
