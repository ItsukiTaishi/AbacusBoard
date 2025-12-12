//
//  AbacusViewModel.swift
//  Abacus
//
//  Created by hasegawa on 2025/12/08.
//

import Foundation



@Observable class AbacusViewModel{
    
    var columns: [AbacusColumn] = (0..<AbacusConstants.columnCount).map { AbacusColumn(id: $0) }
    
    var currentValue: Double {
        print()
        var total = 0.0
        for i in 0..<columns.count{
            let place = pow(10.0, Double(columns.count - (AbacusConstants.onePlace + 1) - i))
//            print(place)
            let digit = (columns[i].topBeadState ? 5 : 0) + columns[i].bottomBeadCount
            print(digit)
            total += Double(digit) * place
        }
        return total
    }
    
    func handleTopBeadDrag(at columnIndex: Int, dragHeight: CGFloat) {
            if dragHeight > AbacusConstants.dragThreshold {
                columns[columnIndex].topBeadState = true
            } else if dragHeight < -AbacusConstants.dragThreshold {
                columns[columnIndex].topBeadState = false
            }
        }
    
    func handleBottomBeadDrag(at columnIndex: Int, beadIndex: Int, dragHeight: CGFloat) {
            if dragHeight < -AbacusConstants.dragThreshold {
                // 上にドラッグ → この珠より上を全部上げる
                columns[columnIndex].bottomBeadCount = max(columns[columnIndex].bottomBeadCount, beadIndex + 1)
            } else if dragHeight > AbacusConstants.dragThreshold {
                // 下にドラッグ → この珠より下を全部下げる
                columns[columnIndex].bottomBeadCount = min(columns[columnIndex].bottomBeadCount, beadIndex)
            }
        }
    
    func reset() {
        columns = (0..<AbacusConstants.columnCount).map { AbacusColumn(id: $0) }
        }
    
}
