//
//  AbacusColumn.swift
//  Abacus
//
//  Created by hasegawa on 2025/12/08.
//

import Foundation


struct AbacusColumn: Identifiable{
    let id: Int
    var topBeadState: Bool = false
    var bottomBeadCount: Int = 0
    
    var digitValue: Int{
        (topBeadState ? 5 : 0) + bottomBeadCount
    }
    
}
