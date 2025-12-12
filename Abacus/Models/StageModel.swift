//
//  StageModel.swift
//  Abacus
//
//  Created by hasegawa on 2025/12/10.
//

import Foundation

struct Stage {
    let id: Int
    let name: String
    let turn: [Turn]
    let isCompleted: Bool
    let timeLimit: TimeInterval
}


struct Problem{
    let expression: String
    let correctAnswer: Int
    let timeLimit: TimeInterval
}


struct Turn {
    let problem: [Problem]
    let timeLimit: TimeInterval
    
}
