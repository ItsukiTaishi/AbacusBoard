//
//  BeadsLineView.swift
//  Abacus
//
//  Created by hasegawa on 2025/12/08.
//

import SwiftUI

struct BeadsLineView: View {
    @Environment(AbacusViewModel.self) var viewModel
    
    let columnIndex: Int
    
    var body: some View {
        
        ZStack {
            // 軸（棒）
            Rectangle()
                .frame(width: AbacusConstants.rodWidth, height: AbacusConstants.rodHeight)
            
            VStack {
                // 上の珠（5珠）
                BeadView()
                    .frame(width: AbacusConstants.beadWidth, height: AbacusConstants.beadHeight)
                    .offset(y: topBeadOffsetY)
                    .animation(.easeOut(duration: AbacusConstants.beadAnimationDuration), value: viewModel.columns[columnIndex].topBeadState)
                    .gesture(
                        DragGesture()
                            .onEnded { value in
                                viewModel.handleTopBeadDrag(at: columnIndex, dragHeight: value.translation.height)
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
                    BeadView()
                        .frame(width: AbacusConstants.beadWidth, height: AbacusConstants.beadHeight)
                        .offset(y: bottomBeadOffset(index: index))
                        .animation(.easeOut(duration: AbacusConstants.beadAnimationDuration), value: viewModel.columns[columnIndex].bottomBeadCount)
                        .gesture(
                            DragGesture()
                                .onEnded { value in
                                    viewModel.handleBottomBeadDrag(at: columnIndex, beadIndex: index, dragHeight: value.translation.height)
                                }
                        )
                }
            }
        }
    }
    
    private var topBeadOffsetY: CGFloat {
        viewModel.columns[columnIndex].topBeadState
            ? AbacusConstants.topBeadDownPosition
            : AbacusConstants.topBeadUpPosition
    }
    
    
    
    private func bottomBeadOffset(index: Int) -> CGFloat {
        let isUp = index < viewModel.columns[columnIndex].bottomBeadCount
        return isUp ? AbacusConstants.bottomBeadUpPosition : AbacusConstants.bottomBeadDownPosition
    }
}


