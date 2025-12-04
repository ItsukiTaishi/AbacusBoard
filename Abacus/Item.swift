//
//  Item.swift
//  Abacus
//
//  Created by 山田大陽 on 2025/12/04.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
